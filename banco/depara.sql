-- De-paras: o que a carga precisa (visões sobre o bruto), as sugestões e as decisões.
-- Idempotente. Roda ao final de cada carga (TOTVS ou Sankhya). Usa sempre a extração mais recente.

CREATE OR REPLACE FUNCTION depara.num(t text) RETURNS numeric
LANGUAGE sql IMMUTABLE AS $$ SELECT nullif(replace(t, ',', '.'), '')::numeric $$;
CREATE OR REPLACE FUNCTION depara.digitos(t text) RETURNS text
LANGUAGE sql IMMUTABLE AS $$  -- só os dígitos; vazio ou só zeros vira nulo
    SELECT CASE WHEN regexp_replace(coalesce(t, ''), '\D', '', 'g') ~ '^0*$' THEN NULL
                ELSE regexp_replace(t, '\D', '', 'g') END $$;

-- Tabelas do Sankhya ainda não exportadas existem vazias, para as visões funcionarem
CREATE SCHEMA IF NOT EXISTS sankhya;
CREATE TABLE IF NOT EXISTS sankhya.tsiemp (codemp text, nomefantasia text, razaosocial text, cgc text);
CREATE TABLE IF NOT EXISTS sankhya.tgfnat (codnat text, descrnat text, analitica text, ativa text, codnatpai text);
CREATE TABLE IF NOT EXISTS sankhya.tgftit (codtiptit text, descrtiptit text, ativo text);
CREATE TABLE IF NOT EXISTS sankhya.tsicus (codcencus text, descrcencus text, ativo text, analitico text);
CREATE TABLE IF NOT EXISTS sankhya.tsicta (codctabcoint text, descricao text, codbco text, codage text, codctabco text, codemp text);
CREATE TABLE IF NOT EXISTS sankhya.tgfpar (codparc text, nomeparc text, razaosocial text, cgc_cpf text,
                                           tippessoa text, cliente text, fornecedor text, ativo text, ad_idexterno text);

-- Sugestões (vêm de mapeamento/de-para/*_sugestao.csv, recarregadas a cada carga)
CREATE TABLE IF NOT EXISTS depara.natureza_sugestao (
    emp char(2), carteira text, codigo_totvs text, codnat_sugerido text, confianca text, motivo text);
CREATE TABLE IF NOT EXISTS depara.tipo_titulo_sugestao (
    carteira text, tipo_totvs text, codtiptit_sugerido text, tratamento_sugerido text, confianca text, motivo text);

-- Decisões do negócio (nunca são apagadas pela carga)
DROP TABLE IF EXISTS depara.natureza CASCADE;  -- versão anterior, sem carteira e ainda vazia
CREATE TABLE IF NOT EXISTS depara.natureza_decisao (
    emp char(2) NOT NULL, carteira text NOT NULL CHECK (carteira IN ('CR','CP')), codigo_totvs text NOT NULL,
    codnat_sankhya text, observacao text, responsavel text, atualizado_em timestamptz DEFAULT now(),
    PRIMARY KEY (emp, carteira, codigo_totvs));
CREATE TABLE IF NOT EXISTS depara.conta_bancaria (
    emp char(2) NOT NULL, banco text NOT NULL, agencia text NOT NULL, conta text NOT NULL,
    codctabcoint bigint, observacao text, responsavel text, atualizado_em timestamptz DEFAULT now(),
    PRIMARY KEY (emp, banco, agencia, conta));
CREATE TABLE IF NOT EXISTS depara.tipo_titulo (
    carteira text NOT NULL CHECK (carteira IN ('CR','CP')), tipo_totvs text NOT NULL,
    codtiptit_sankhya bigint, tratamento text, observacao text, responsavel text, atualizado_em timestamptz DEFAULT now(),
    PRIMARY KEY (carteira, tipo_totvs));

CREATE OR REPLACE VIEW depara.v_ultima_extracao AS
SELECT max(data_extracao) AS data_extracao FROM controle.carga_arquivo WHERE tabela IN ('se1','se2');

CREATE OR REPLACE VIEW depara.v_receber_aberto AS
SELECT e.* FROM bruto.se1 e JOIN depara.v_ultima_extracao u USING (data_extracao)
WHERE depara.num(e.e1_saldo) > 0;

CREATE OR REPLACE VIEW depara.v_pagar_aberto AS
SELECT e.* FROM bruto.se2 e JOIN depara.v_ultima_extracao u USING (data_extracao)
WHERE depara.num(e.e2_saldo) > 0;

-- Empresas: TOTVS (empresa + filial) x Sankhya (CODEMP), pelo CNPJ quando houver
CREATE OR REPLACE VIEW depara.v_empresas AS
SELECT x.emp, x.filial, x.descricao, e.codemp, e.nomefantasia, e.cgc
FROM (VALUES ('01','01','Aplidigital - matriz SP','05552901000100'),
             ('01','02','Aplidigital - filial SC','05552901000290'),
             ('02','01','Content','03994067000187')) x(emp, filial, descricao, cnpj)
LEFT JOIN sankhya.tsiemp e ON depara.digitos(e.cgc) = x.cnpj;

-- Naturezas usadas nos títulos em aberto, por empresa e carteira, com sugestão e decisão
DROP VIEW IF EXISTS depara.v_naturezas;
CREATE VIEW depara.v_naturezas AS
WITH uso AS (
    SELECT emp, 'CR'::text carteira, e1_naturez cod, count(*) qtd, sum(depara.num(e1_saldo)) saldo
      FROM depara.v_receber_aberto GROUP BY 1, 2, 3
    UNION ALL
    SELECT emp, 'CP', e2_naturez, count(*), sum(depara.num(e2_saldo)) FROM depara.v_pagar_aberto GROUP BY 1, 2, 3),
sed AS (  -- o cadastro da Content repete a natureza por filial: fica uma linha por código
    SELECT DISTINCT ON (s.emp, s.ed_codigo) s.emp, s.ed_codigo, s.ed_descric, s.ed_cond, (s.ed_msblql = '1') bloqueada
    FROM bruto.sed s JOIN (SELECT max(data_extracao) d FROM bruto.sed) m ON s.data_extracao = m.d
    ORDER BY s.emp, s.ed_codigo, (s.ed_msblql = '1'), s.ed_filial)
SELECT u.emp, u.carteira, u.cod codigo_totvs, s.ed_descric descricao_totvs, s.bloqueada,
       (s.ed_codigo IS NULL) fora_do_cadastro, u.qtd, u.saldo,
       g.codnat_sugerido, ns.descrnat descricao_sugerida, g.confianca, g.motivo,
       d.codnat_sankhya codnat_decidido, nd.descrnat descricao_decidida, d.observacao, d.responsavel
FROM uso u
LEFT JOIN sed s ON s.emp = u.emp AND s.ed_codigo = u.cod
LEFT JOIN depara.natureza_sugestao g ON g.emp = u.emp AND g.carteira = u.carteira AND coalesce(g.codigo_totvs, '') = u.cod
LEFT JOIN sankhya.tgfnat ns ON ns.codnat = g.codnat_sugerido
LEFT JOIN depara.natureza_decisao d ON d.emp = u.emp AND d.carteira = u.carteira AND d.codigo_totvs = u.cod
LEFT JOIN sankhya.tgfnat nd ON nd.codnat = d.codnat_sankhya;

-- Tipos de título usados nos títulos em aberto, com sugestão e decisão
DROP VIEW IF EXISTS depara.v_tipos_titulo;
CREATE VIEW depara.v_tipos_titulo AS
WITH t AS (
    SELECT 'CR'::text carteira, e1_tipo tipo, emp, count(*) qtd, sum(depara.num(e1_saldo)) saldo FROM depara.v_receber_aberto GROUP BY 1, 2, 3
    UNION ALL
    SELECT 'CP', e2_tipo, emp, count(*), sum(depara.num(e2_saldo)) FROM depara.v_pagar_aberto GROUP BY 1, 2, 3),
a AS (SELECT carteira, tipo,
             sum(qtd) FILTER (WHERE emp = '01') qtd_aplidigital, sum(saldo) FILTER (WHERE emp = '01') saldo_aplidigital,
             sum(qtd) FILTER (WHERE emp = '02') qtd_content,     sum(saldo) FILTER (WHERE emp = '02') saldo_content
      FROM t GROUP BY 1, 2)
SELECT a.carteira, a.tipo tipo_totvs, a.qtd_aplidigital, a.saldo_aplidigital, a.qtd_content, a.saldo_content,
       g.codtiptit_sugerido, ts.descrtiptit descricao_sugerida, g.tratamento_sugerido, g.confianca, g.motivo,
       d.codtiptit_sankhya codtiptit_decidido, d.tratamento tratamento_decidido, d.observacao
FROM a
LEFT JOIN depara.tipo_titulo_sugestao g ON g.carteira = a.carteira AND g.tipo_totvs = a.tipo
LEFT JOIN sankhya.tgftit ts ON ts.codtiptit = g.codtiptit_sugerido
LEFT JOIN depara.tipo_titulo d ON d.carteira = a.carteira AND d.tipo_totvs = a.tipo;

-- Contas bancárias do TOTVS x contas do Sankhya (banco + agência + conta, sem zeros à esquerda)
DROP VIEW IF EXISTS depara.v_contas_bancarias;
CREATE VIEW depara.v_contas_bancarias AS
WITH port AS (
    SELECT emp, e1_portado b, e1_agedep a, e1_conta c, count(*) qtd, sum(depara.num(e1_saldo)) saldo
    FROM depara.v_receber_aberto WHERE e1_portado <> '' GROUP BY 1, 2, 3, 4),
cta AS (
    SELECT c.*, ltrim(depara.digitos(c.codbco), '0') kb, ltrim(depara.digitos(c.codage), '0') ka,
           ltrim(depara.digitos(c.codctabco), '0') kc
    FROM sankhya.tsicta c)
SELECT b.emp, b.a6_cod banco, b.a6_agencia agencia, b.a6_numcon conta, b.a6_nome nome,
       depara.num(b.a6_salatu) saldo_cadastro_totvs,
       NOT (b.a6_blocked = '1' OR b.a6_nome ILIKE '%NAO USAR%' OR b.a6_nome ILIKE 'INATIVO%') ativa,
       coalesce(p.qtd, 0) qtd_titulos_cr, coalesce(p.saldo, 0) saldo_titulos_cr,
       (SELECT string_agg(c.codctabcoint || ' ' || coalesce(c.descricao, ''), ' | ') FROM cta c
         WHERE c.kb = ltrim(depara.digitos(b.a6_cod), '0') AND c.ka = ltrim(depara.digitos(b.a6_agencia), '0')
           AND (c.codemp IS NULL OR c.codemp IN (SELECT e.codemp FROM depara.v_empresas e WHERE e.emp = b.emp))
           AND (c.kc = ltrim(depara.digitos(b.a6_numcon), '0')
                OR left(c.kc, -1) = ltrim(depara.digitos(b.a6_numcon), '0'))) contas_sankhya_encontradas,
       d.codctabcoint codctabcoint_decidido, d.observacao
FROM (SELECT s.* FROM bruto.sa6 s JOIN (SELECT max(data_extracao) data_extracao FROM bruto.sa6) m USING (data_extracao)) b
LEFT JOIN port p ON p.emp = b.emp AND p.b = b.a6_cod AND p.a = b.a6_agencia AND p.c = b.a6_numcon
LEFT JOIN depara.conta_bancaria d ON d.emp = b.emp AND d.banco = b.a6_cod AND d.agencia = b.a6_agencia AND d.conta = b.a6_numcon;

-- Parceiros com título em aberto x parceiros do Sankhya, pelo CNPJ/CPF
DROP VIEW IF EXISTS depara.v_parceiros;
CREATE VIEW depara.v_parceiros AS
WITH tit AS (
    SELECT emp, 'Cliente'::text papel, e1_cliente cod, e1_loja loja, count(*) qtd, sum(depara.num(e1_saldo)) saldo
      FROM depara.v_receber_aberto GROUP BY 1, 2, 3, 4
    UNION ALL
    SELECT emp, 'Fornecedor', e2_fornece, e2_loja, count(*), sum(depara.num(e2_saldo))
      FROM depara.v_pagar_aberto GROUP BY 1, 2, 3, 4),
cad AS (
    SELECT emp, 'Cliente'::text papel, a1_cod cod, a1_loja loja, a1_nome nome, a1_cgc cgc, a1_est uf FROM bruto.sa1
     WHERE data_extracao = (SELECT max(data_extracao) FROM bruto.sa1)
    UNION ALL
    SELECT emp, 'Fornecedor', a2_cod, a2_loja, a2_nome, a2_cgc, a2_est FROM bruto.sa2
     WHERE data_extracao = (SELECT max(data_extracao) FROM bruto.sa2)),
par AS (SELECT depara.digitos(cgc_cpf) doc, count(*) n, min(codparc::bigint) codparc, min(nomeparc) nomeparc
        FROM sankhya.tgfpar WHERE depara.digitos(cgc_cpf) IS NOT NULL GROUP BY 1)
SELECT t.emp, t.papel, t.cod, t.loja, coalesce(c.nome, o.nome) nome, coalesce(c.cgc, o.cgc) cgc,
       coalesce(c.uf, o.uf) uf, (c.cod IS NULL AND o.cod IS NOT NULL) cadastro_na_outra_empresa, t.qtd, t.saldo,
       p.codparc codparc_sankhya, p.nomeparc nome_sankhya,
       CASE WHEN coalesce(c.cod, o.cod) IS NULL THEN 'Sem cadastro no TOTVS'
            WHEN coalesce(c.uf, o.uf) = 'EX' THEN CASE WHEN p.codparc IS NULL THEN 'Estrangeiro: procurar pelo nome' ELSE 'Encontrado' END
            WHEN depara.digitos(coalesce(c.cgc, o.cgc)) IS NULL THEN 'Sem CNPJ/CPF no TOTVS'
            WHEN p.codparc IS NULL THEN 'Não existe no Sankhya: entra na carga de parceiros'
            WHEN p.n > 1 THEN 'CNPJ repetido no Sankhya: escolher'
            ELSE 'Encontrado' END situacao
FROM tit t
LEFT JOIN cad c ON c.emp = t.emp AND c.papel = t.papel AND c.cod = t.cod AND c.loja = t.loja
LEFT JOIN cad o ON o.emp <> t.emp AND o.papel = t.papel AND o.cod = t.cod AND o.loja = t.loja  -- a Content usa clientes do cadastro da Aplidigital
LEFT JOIN par p ON p.doc = depara.digitos(coalesce(c.cgc, o.cgc));
