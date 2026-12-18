-- De-paras: o que a carga precisa (visões sobre o bruto) e onde ficam as decisões (tabelas).
-- Idempotente. Roda ao final de cada carregar.bat. Usa sempre a extração mais recente.

CREATE OR REPLACE FUNCTION depara.num(t text) RETURNS numeric
LANGUAGE sql IMMUTABLE AS $$ SELECT nullif(replace(t, ',', '.'), '')::numeric $$;

-- Tabelas de decisão (preenchidas pelo negócio; nunca são apagadas pela carga)
CREATE TABLE IF NOT EXISTS depara.natureza (
    emp char(2) NOT NULL, codigo_totvs text NOT NULL,
    codnat_sankhya bigint, observacao text, responsavel text, atualizado_em timestamptz DEFAULT now(),
    PRIMARY KEY (emp, codigo_totvs));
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

-- Naturezas: todas do cadastro, com o volume em aberto que depende de cada uma
CREATE OR REPLACE VIEW depara.v_naturezas AS
WITH uso AS (
    SELECT emp, e1_naturez AS cod, count(*) qtd_cr, sum(depara.num(e1_saldo)) saldo_cr, 0 qtd_cp, 0::numeric saldo_cp
      FROM depara.v_receber_aberto GROUP BY 1, 2
    UNION ALL
    SELECT emp, e2_naturez, 0, 0, count(*), sum(depara.num(e2_saldo))
      FROM depara.v_pagar_aberto GROUP BY 1, 2),
u AS (SELECT emp, cod, sum(qtd_cr) qtd_cr, sum(saldo_cr) saldo_cr, sum(qtd_cp) qtd_cp, sum(saldo_cp) saldo_cp
        FROM uso GROUP BY 1, 2)
SELECT coalesce(n.emp, u.emp) emp, coalesce(n.ed_codigo, u.cod) codigo_totvs, n.ed_descric descricao,
       n.ed_cond condicao, n.ed_pai natureza_pai, (n.ed_msblql = '1') bloqueada,
       (n.ed_codigo IS NULL) fora_do_cadastro,
       coalesce(u.qtd_cr, 0) qtd_cr, coalesce(u.saldo_cr, 0) saldo_cr,
       coalesce(u.qtd_cp, 0) qtd_cp, coalesce(u.saldo_cp, 0) saldo_cp,
       (u.cod IS NOT NULL) usada_em_aberto,
       d.codnat_sankhya, d.observacao
FROM (SELECT s.* FROM bruto.sed s JOIN (SELECT max(data_extracao) data_extracao FROM bruto.sed) m USING (data_extracao)) n
FULL JOIN u ON u.emp = n.emp AND u.cod = n.ed_codigo
LEFT JOIN depara.natureza d ON d.emp = coalesce(n.emp, u.emp) AND d.codigo_totvs = coalesce(n.ed_codigo, u.cod);

-- Tipos de título usados nos títulos em aberto, com o tratamento padrão sugerido
CREATE OR REPLACE VIEW depara.v_tipos_titulo AS
WITH t AS (
    SELECT 'CR' carteira, e1_tipo tipo, emp, count(*) qtd, sum(depara.num(e1_saldo)) saldo FROM depara.v_receber_aberto GROUP BY 1, 2, 3
    UNION ALL
    SELECT 'CP', e2_tipo, emp, count(*), sum(depara.num(e2_saldo)) FROM depara.v_pagar_aberto GROUP BY 1, 2, 3)
SELECT t.carteira, t.tipo tipo_totvs,
       CASE t.tipo WHEN 'NF' THEN 'Nota fiscal' WHEN 'FT' THEN 'Fatura' WHEN 'BOL' THEN 'Boleto'
            WHEN 'RA' THEN 'Recebimento antecipado' WHEN 'PA' THEN 'Pagamento antecipado'
            WHEN 'PR' THEN 'Provisório' WHEN 'TX' THEN 'Taxa / imposto' WHEN 'TXA' THEN 'Taxa / imposto (aglutinado)'
            WHEN 'ISS' THEN 'ISS' WHEN 'NDF' THEN 'Nota de débito do fornecedor' WHEN 'INV' THEN 'Invoice (importação)'
            WHEN 'CC' THEN 'Cartão de crédito' WHEN 'RC' THEN 'Recibo' END descricao_padrao,
       CASE WHEN t.tipo IN ('RA','PA','NDF') THEN 'Adiantamento/crédito: conferir com o Financeiro antes de carregar'
            WHEN t.tipo = 'PR' THEN 'Provisório: decidir se entra na carga'
            WHEN t.tipo IN ('TX','TXA','ISS') THEN 'Imposto: confirmar se o Sankhya vai gerar de novo'
            ELSE 'Carregar' END tratamento_sugerido,
       sum(t.qtd) FILTER (WHERE t.emp = '01') qtd_aplidigital, sum(t.saldo) FILTER (WHERE t.emp = '01') saldo_aplidigital,
       sum(t.qtd) FILTER (WHERE t.emp = '02') qtd_content,     sum(t.saldo) FILTER (WHERE t.emp = '02') saldo_content,
       d.codtiptit_sankhya, d.tratamento tratamento_decidido
FROM t LEFT JOIN depara.tipo_titulo d ON d.carteira = t.carteira AND d.tipo_totvs = t.tipo
GROUP BY t.carteira, t.tipo, d.codtiptit_sankhya, d.tratamento;

-- Contas bancárias do cadastro, com saldo e uso como portador nos títulos a receber em aberto
CREATE OR REPLACE VIEW depara.v_contas_bancarias AS
WITH port AS (
    SELECT emp, e1_portado b, e1_agedep a, e1_conta c, count(*) qtd, sum(depara.num(e1_saldo)) saldo
    FROM depara.v_receber_aberto WHERE e1_portado <> '' GROUP BY 1, 2, 3, 4)
SELECT b.emp, b.a6_cod banco, b.a6_agencia agencia, b.a6_numcon conta, b.a6_nome nome,
       depara.num(b.a6_salatu) saldo_atual,
       NOT (b.a6_blocked = '1' OR b.a6_nome ILIKE '%NAO USAR%' OR b.a6_nome ILIKE 'INATIVO%') ativa,
       coalesce(p.qtd, 0) qtd_titulos_cr, coalesce(p.saldo, 0) saldo_titulos_cr,
       d.codctabcoint, d.observacao
FROM (SELECT s.* FROM bruto.sa6 s JOIN (SELECT max(data_extracao) data_extracao FROM bruto.sa6) m USING (data_extracao)) b
LEFT JOIN port p ON p.emp = b.emp AND p.b = b.a6_cod AND p.a = b.a6_agencia AND p.c = b.a6_numcon
LEFT JOIN depara.conta_bancaria d ON d.emp = b.emp AND d.banco = b.a6_cod AND d.agencia = b.a6_agencia AND d.conta = b.a6_numcon;
