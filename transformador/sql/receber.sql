-- TGFFIN (contas a receber) — títulos com saldo na data de corte.
-- Template da Sankhya ainda NÃO recebido: colunas provisórias (ver entidades.py).
-- Parcelas futuras de HaaS (prefixo TRM, vencimento após o corte) NÃO entram: viram contrato.
WITH t AS (
    SELECT s.*, num(E1_SALDO) AS saldo, num(E1_SDACRES) AS acres, num(E1_SDDECRE) AS decres,
        CASE
            WHEN E1_TIPO IN ('PIS','COF','CSL','IRF','IR-','ISS','INS') THEN 'IMPOSTO_ABATIMENTO'
            WHEN E1_TIPO IN ('RA','NCC')                                THEN 'CREDITO_CLIENTE'
            WHEN E1_PREFIXO = 'TRM' AND E1_VENCREA > '{CORTE}'          THEN 'HAAS_PARCELA_FUTURA'
            WHEN E1_PREFIXO = 'TRM'                                     THEN 'HAAS_VENCIDA'
            ELSE 'TITULO'
        END AS categoria
    FROM SE1 s
    WHERE num(E1_SALDO) > 0
),
cli AS (SELECT EMP, A1_COD, A1_LOJA, dig(A1_CGC) AS doc, A1_PESSOA AS pessoa FROM SA1),
sk AS (SELECT dig(CGC_CPF) AS doc, min(CODPARC) AS codparc FROM SK_TGFPAR WHERE dig(CGC_CPF) <> '' GROUP BY 1)
SELECT
    t.EMP || '-' || t.E1_FILIAL || '-' || t.E1_PREFIXO || '-' || t.E1_NUM || '-' || t.E1_PARCELA || '-' || t.E1_TIPO AS AD_IDEXTERNO,
    COALESCE(e.CODEMP, '')                          AS CODEMP,
    COALESCE(sk.codparc, '')                        AS CODPARC,
    CASE WHEN sk.codparc IS NULL THEN COALESCE(NULLIF(c.doc, ''), 'SA1-' || t.EMP || '-' || t.E1_CLIENTE || t.E1_LOJA) ELSE '' END AS ID_EXTERNO_CODPARC,
    '1'                                             AS RECDESP,
    t.E1_NUM                                        AS NUMNOTA,
    t.E1_PREFIXO                                    AS SERIENOTA,
    t.E1_PARCELA                                    AS DESDOBRAMENTO,
    dt(t.E1_EMISSAO)                                AS DTNEG,
    dt(t.E1_VENCREA)                                AS DTVENC,
    round(t.saldo + t.acres - t.decres, 2)          AS VLRDESDOB,
    COALESCE(n.CODNAT, '')                          AS CODNAT,
    COALESCE(tp.CODTIPTIT, '')                      AS CODTIPTIT,
    COALESCE(cb.CODCTABCOINT, '')                   AS CODCTABCOINT,
    t.E1_NUMBCO                                     AS NOSSONUM,
    'N'                                             AS PROVISAO,
    left(t.E1_HIST, 255)                            AS HISTORICO,
    -- apoio
    t.EMP                                           AS _EMPRESA,
    t.categoria                                     AS _CATEGORIA,
    round(t.saldo, 2)                               AS _VALOR,
    t.E1_NATUREZ                                    AS _NATUREZA_TOTVS,
    t.E1_TIPO                                       AS _TIPO_TOTVS,
    t.E1_PORTADO || '/' || t.E1_AGEDEP || '/' || t.E1_CONTA AS _CONTA_COBRANCA,
    t.E1_SITUACA                                    AS _SITUACAO_COBRANCA,
    t.E1_MOEDA                                      AS _MOEDA,
    t.E1_PNUMBER                                    AS _PART_NUMBER,
    t.E1_SNUMBER                                    AS _NUMERO_SERIE,
    t.E1_XREVFIN                                    AS _REVENDA_FINAL,
    concat_ws(' | ',
        CASE WHEN e.CODEMP IS NULL THEN 'empresa/filial sem de-para' END,
        CASE WHEN c.doc IS NULL THEN 'cliente não encontrado no cadastro' END,
        CASE WHEN n.CODNAT IS NULL THEN 'natureza ' || t.E1_NATUREZ || ' sem de-para' END,
        CASE WHEN tp.CODTIPTIT IS NULL THEN 'tipo ' || t.E1_TIPO || ' sem de-para' END,
        CASE WHEN t.E1_PORTADO <> '' AND cb.CODCTABCOINT IS NULL THEN 'conta de cobrança sem de-para' END,
        CASE WHEN COALESCE(TRY_CAST(t.E1_MOEDA AS INTEGER), 1) > 1 THEN 'título em moeda estrangeira' END
    )                                               AS _EXCECAO
FROM t
LEFT JOIN cli c ON c.EMP = t.EMP AND c.A1_COD = t.E1_CLIENTE AND c.A1_LOJA = t.E1_LOJA
LEFT JOIN sk ON sk.doc = c.doc AND c.doc <> ''
LEFT JOIN dp_empresas e ON e.EMP = t.EMP AND (e.FILIAL = t.E1_FILIAL OR e.FILIAL = '')
LEFT JOIN dp_naturezas n ON n.NATUREZA_TOTVS = t.E1_NATUREZ
LEFT JOIN dp_tipos_titulo tp ON tp.CARTEIRA = 'RECEBER' AND tp.TIPO_TOTVS = t.E1_TIPO
LEFT JOIN dp_contas_bancarias cb ON cb.EMP = t.EMP AND cb.BANCO = t.E1_PORTADO AND cb.AGENCIA = t.E1_AGEDEP AND cb.CONTA = t.E1_CONTA
ORDER BY t.EMP, t.categoria, t.E1_VENCREA
