-- Simulação da carga de títulos (TGFFIN provisório) e saldos bancários (TGFMBC).
-- Parâmetros (set_config antes de rodar): carga.corte (AAAA-MM-DD), carga.codlanc, carga.codtipoper, carga.origmov.
-- Parceiros e produtos NÃO são carregados: os cadastros de produção do Sankhya são a referência (decisão do Financeiro, 18/12).

-- TGFFIN: o template da Sankhya ainda não chegou. Colunas provisórias + colunas de controle (prefixo _, não vão no arquivo).
CREATE TABLE IF NOT EXISTS carga.tgffin_provisorio (
    ad_idexterno text, codemp text, codparc text, recdesp text, numnota text, serienota text, desdobramento text,
    dtneg text, dtvenc text, vlrdesdob text, codmoeda text, vlrmoeda text, codnat text, codcencus text,
    codtiptit text, codctabcoint text, nossonum text, codbarra text, provisao text, historico text,
    _empresa text, _carteira text, _categoria text, _status text, _motivo text, _valor numeric,
    _natureza_totvs text, _tipo_totvs text, _parceiro_totvs text, _nome text, _vencimento date, _valor_moeda numeric);
ALTER TABLE carga.tgffin_provisorio ADD COLUMN IF NOT EXISTS _valor_moeda numeric;
COMMENT ON TABLE carga.tgffin_provisorio IS 'Títulos a pagar/receber. Layout PROVISÓRIO até a Sankhya enviar o template do TGFFIN.';

TRUNCATE carga.tgffin_provisorio;
TRUNCATE carga.tgfmbc;

CREATE OR REPLACE FUNCTION pg_temp.dt(t text) RETURNS text LANGUAGE sql AS
$$ SELECT CASE WHEN t ~ '^\d{8}$' THEN substr(t,7,2) || '/' || substr(t,5,2) || '/' || substr(t,1,4) END $$;
CREATE OR REPLACE FUNCTION pg_temp.vl(v numeric) RETURNS text LANGUAGE sql AS
$$ SELECT replace(to_char(round(v, 2), 'FM9999999999990.00'), '.', ',') $$;
CREATE OR REPLACE FUNCTION pg_temp.norm(t text) RETURNS text LANGUAGE sql AS
$$ SELECT nullif(regexp_replace(upper(translate(coalesce(t,''), 'ÁÀÂÃÉÊÍÓÔÕÚÇáàâãéêíóôõúç', 'AAAAEEIOOOUCAAAAEEIOOOUC')), '[^A-Z0-9]', '', 'g'), '') $$;

-- Cadastro de clientes/fornecedores do TOTVS (a Content usa clientes do cadastro da Aplidigital)
CREATE TEMP TABLE cad AS
SELECT emp, 'CR'::text carteira, a1_cod cod, a1_loja loja, a1_nome nome, depara.digitos(a1_cgc) doc, a1_est uf
  FROM bruto.sa1 WHERE data_extracao = (SELECT max(data_extracao) FROM bruto.sa1)
UNION ALL
SELECT emp, 'CP', a2_cod, a2_loja, a2_nome, depara.digitos(a2_cgc), a2_est
  FROM bruto.sa2 WHERE data_extracao = (SELECT max(data_extracao) FROM bruto.sa2);

CREATE TEMP TABLE par_doc AS
SELECT depara.digitos(cgc_cpf) doc, count(*) n, min(codparc::bigint) codparc FROM sankhya.tgfpar
WHERE depara.digitos(cgc_cpf) IS NOT NULL GROUP BY 1;
CREATE TEMP TABLE par_nome AS
SELECT pg_temp.norm(n) nome, count(DISTINCT codparc) n, min(codparc::bigint) codparc
FROM (SELECT codparc, nomeparc n FROM sankhya.tgfpar UNION ALL SELECT codparc, razaosocial FROM sankhya.tgfpar) x
WHERE pg_temp.norm(n) IS NOT NULL GROUP BY 1;

-- Títulos em aberto (receber e pagar) num formato único
CREATE TEMP TABLE tit AS
SELECT 'CR'::text carteira, emp, e1_filial filial, e1_prefixo prefixo, e1_num num, e1_parcela parcela, e1_tipo tipo,
       e1_cliente cod, e1_loja loja, e1_nomcli nome_tit, e1_emissao emissao, e1_vencrea vencrea,
       depara.num(e1_saldo) + coalesce(depara.num(e1_sdacres), 0) - coalesce(depara.num(e1_sddecre), 0) saldo,
       coalesce(nullif(e1_moeda, ''), '1') moeda, NULL::numeric txmoeda, e1_naturez natureza, e1_portado portado,
       e1_agedep agedep, e1_conta conta, e1_numbco nossonum, NULL::text codbar, e1_hist hist
FROM depara.v_receber_aberto
UNION ALL
SELECT 'CP', emp, e2_filial, e2_prefixo, e2_num, e2_parcela, e2_tipo, e2_fornece, e2_loja, e2_nomfor, e2_emissao, e2_vencrea,
       depara.num(e2_saldo) + coalesce(depara.num(e2_sdacres), 0) - coalesce(depara.num(e2_sddecre), 0),
       coalesce(nullif(e2_moeda, ''), '1'), depara.num(e2_txmoeda), e2_naturez, NULL, NULL, NULL, NULL, e2_codbar, e2_hist
FROM depara.v_pagar_aberto;

CREATE TEMP TABLE sim AS
SELECT t.*,
       coalesce(c.nome, o.nome, t.nome_tit) nome, coalesce(c.doc, o.doc) doc, coalesce(c.uf, o.uf) uf,
       -- categoria: o que fica fora da carga e por quê
       CASE WHEN t.carteira = 'CR' AND (t.tipo LIKE '%-' OR t.tipo IN ('PIS','COF','CSL','IRF','ISS','INS'))
                 THEN 'IMPOSTO_ABATIMENTO'
            WHEN t.carteira = 'CR' AND t.prefixo = 'TRM' AND t.vencrea > to_char(current_setting('carga.corte')::date, 'YYYYMMDD')
                 THEN 'HAAS_PARCELA_FUTURA'
            WHEN t.carteira = 'CP' AND t.natureza = 'EMPRESTIMO' THEN 'EMPRESTIMO'
            WHEN coalesce(tt.tratamento, ts.tratamento_sugerido, 'Carregar') NOT IN ('Carregar', 'Carregar com ajuste')
                 THEN 'TRATAMENTO_' || t.tipo
            ELSE 'TITULO' END categoria,
       coalesce(tt.tratamento, ts.tratamento_sugerido) tratamento,
       e.codemp,
       -- natureza: decisão do Financeiro; sem decisão, a sugestão
       coalesce(nd.codnat_sankhya, CASE WHEN ns.codnat_sugerido ~ '^\d+$' THEN ns.codnat_sugerido END) codnat,
       (nd.codnat_sankhya IS NULL) natureza_por_sugestao,
       coalesce(tt.codtiptit_sankhya::text, ts.codtiptit_sugerido) codtiptit,
       (tt.codtiptit_sankhya IS NULL) tipo_por_sugestao
FROM tit t
LEFT JOIN cad c ON c.emp = t.emp AND c.carteira = t.carteira AND c.cod = t.cod AND c.loja = t.loja
LEFT JOIN cad o ON o.emp <> t.emp AND o.carteira = t.carteira AND o.cod = t.cod AND o.loja = t.loja AND c.cod IS NULL
LEFT JOIN depara.v_empresas e ON e.emp = t.emp AND e.filial = t.filial
LEFT JOIN depara.natureza_decisao nd ON nd.emp = t.emp AND nd.carteira = t.carteira AND nd.codigo_totvs = t.natureza
LEFT JOIN depara.natureza_sugestao ns ON ns.emp = t.emp AND ns.carteira = t.carteira AND coalesce(ns.codigo_totvs, '') = t.natureza
LEFT JOIN depara.tipo_titulo tt ON tt.carteira = t.carteira AND tt.tipo_totvs = t.tipo
LEFT JOIN depara.tipo_titulo_sugestao ts ON ts.carteira = t.carteira AND ts.tipo_totvs = t.tipo;

CREATE TEMP TABLE sim2 AS
SELECT s.*,
       CASE WHEN s.doc IS NOT NULL THEN CASE WHEN pd.n = 1 THEN pd.codparc::text END
            ELSE CASE WHEN pn.n = 1 THEN pn.codparc::text END END codparc,
       CASE WHEN s.doc IS NOT NULL AND pd.n > 1 THEN 'CNPJ repetido no Sankhya'
            WHEN s.doc IS NOT NULL AND pd.n IS NULL THEN 'parceiro não existe no Sankhya'
            WHEN s.doc IS NULL AND s.nome IS NULL THEN 'parceiro sem cadastro no TOTVS'
            WHEN s.doc IS NULL AND coalesce(pn.n, 0) <> 1 THEN
                 CASE WHEN s.uf = 'EX' THEN 'estrangeiro não localizado pelo nome' ELSE 'parceiro sem CNPJ/CPF' END
       END problema_parceiro,
       (SELECT min(c.codctabcoint) FROM depara.v_contas_bancarias v
          LEFT JOIN LATERAL (SELECT coalesce(v.codctabcoint_decidido::text,
                                 CASE WHEN v.contas_sankhya_encontradas NOT LIKE '%|%'
                                      THEN split_part(v.contas_sankhya_encontradas, ' ', 1) END) codctabcoint) c ON true
         WHERE v.emp = s.emp AND v.banco = s.portado AND v.agencia = s.agedep AND v.conta = s.conta) codctabcoint
FROM sim s
LEFT JOIN par_doc pd ON pd.doc = s.doc
LEFT JOIN par_nome pn ON s.doc IS NULL AND pn.nome = pg_temp.norm(s.nome);

INSERT INTO carga.tgffin_provisorio
SELECT emp || '-' || filial || '-' || carteira || '-' || prefixo || '-' || num || '-' || parcela || '-' || tipo,
       codemp, codparc, CASE carteira WHEN 'CR' THEN '1' ELSE '-1' END,
       nullif(ltrim(depara.digitos(num), '0'), ''), prefixo, nullif(parcela, ''),
       pg_temp.dt(emissao), pg_temp.dt(vencrea),
       pg_temp.vl(CASE WHEN moeda = '1' THEN saldo WHEN txmoeda > 0 THEN saldo * txmoeda END),
       moeda, CASE WHEN moeda <> '1' THEN pg_temp.vl(saldo) END,
       codnat, NULL, codtiptit, codctabcoint, nullif(nossonum, ''), nullif(codbar, ''), 'N', left(hist, 255),
       CASE emp WHEN '01' THEN 'Aplidigital' ELSE 'Content' END, carteira, categoria,
       CASE WHEN categoria <> 'TITULO' THEN 'FORA'
            WHEN m.motivo IS NOT NULL THEN 'EXCECAO' ELSE 'CARREGAR' END,
       CASE WHEN categoria <> 'TITULO' THEN
                 CASE categoria WHEN 'IMPOSTO_ABATIMENTO' THEN 'Abatimento de imposto: o Sankhya calcula na baixa'
                                WHEN 'HAAS_PARCELA_FUTURA' THEN 'Parcela HaaS futura: vira contrato, não título'
                                WHEN 'EMPRESTIMO' THEN 'Parcela de empréstimo: aguardando decisão do CFO'
                                ELSE 'Tipo ' || tipo || ': ' || coalesce(tratamento, 'sem tratamento definido') END
            ELSE m.motivo END,
       CASE WHEN moeda = '1' THEN saldo WHEN txmoeda > 0 THEN saldo * txmoeda END,  -- sem taxa: sem valor em R$
       natureza, tipo, cod || '/' || loja, nome, to_date(vencrea, 'YYYYMMDD'),
       CASE WHEN moeda <> '1' THEN saldo END
FROM sim2
LEFT JOIN LATERAL (SELECT nullif(concat_ws(' | ',
        CASE WHEN codemp IS NULL THEN 'empresa/filial sem de-para' END,
        problema_parceiro,
        CASE WHEN codnat IS NULL THEN 'natureza ' || coalesce(nullif(natureza, ''), '(vazia)') || ' sem de-para' END,
        CASE WHEN codtiptit IS NULL THEN 'tipo ' || tipo || ' sem de-para' END,
        CASE WHEN carteira = 'CR' AND coalesce(portado, '') <> '' AND codctabcoint IS NULL THEN 'conta de cobrança sem de-para' END,
        CASE WHEN moeda <> '1' AND coalesce(txmoeda, 0) = 0 THEN 'moeda estrangeira sem taxa' END), '') motivo) m ON true;

-- TGFMBC: saldo de abertura por conta (provisório: saldo do cadastro do TOTVS até chegarem os extratos de 31/12)
INSERT INTO carga.tgfmbc (ad_idexterno, codctabcoint, codlanc, codtipoper, dtlanc, origmov, recdesp, vlrlanc, historico)
SELECT 'SALDO-' || emp || '-' || banco || '-' || agencia || '-' || conta,
       coalesce(codctabcoint_decidido::text,
                CASE WHEN contas_sankhya_encontradas NOT LIKE '%|%' THEN split_part(contas_sankhya_encontradas, ' ', 1) END),
       nullif(current_setting('carga.codlanc'), ''), nullif(current_setting('carga.codtipoper'), ''),
       to_char(current_setting('carga.corte')::date, 'DD/MM/YYYY'), nullif(current_setting('carga.origmov'), ''),
       CASE WHEN saldo_cadastro_totvs >= 0 THEN '1' ELSE '-1' END, pg_temp.vl(abs(saldo_cadastro_totvs)),
       'SALDO INICIAL - IMPLANTACAO SANKHYA'
FROM depara.v_contas_bancarias
WHERE ativa AND coalesce(saldo_cadastro_totvs, 0) <> 0;
