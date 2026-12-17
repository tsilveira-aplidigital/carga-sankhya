-- TGFFIN (contas a pagar) — títulos com saldo na data de corte.
-- Template da Sankhya ainda NÃO recebido: colunas provisórias (ver entidades.py).
WITH t AS (
    SELECT s.*, num(E2_SALDO) AS saldo,
        CASE
            WHEN E2_TIPO IN ('TX','PIS','COF','CSL','IRF','ISS','INS','INSS') THEN 'IMPOSTO_RETIDO'
            WHEN E2_TIPO IN ('PA','NDF')                                     THEN 'ADIANTAMENTO_DEVOLUCAO'
            WHEN COALESCE(TRY_CAST(E2_MOEDA AS INTEGER), 1) > 1              THEN 'MOEDA_ESTRANGEIRA'
            ELSE 'TITULO'
        END AS categoria
    FROM SE2 s
    WHERE num(E2_SALDO) > 0
),
forn AS (SELECT EMP, A2_COD, A2_LOJA, dig(A2_CGC) AS doc, A2_TIPO AS tipo FROM SA2),
sk AS (SELECT dig(CGC_CPF) AS doc, min(CODPARC) AS codparc FROM SK_TGFPAR WHERE dig(CGC_CPF) <> '' GROUP BY 1)
SELECT
    t.EMP || '-' || t.E2_FILIAL || '-' || t.E2_PREFIXO || '-' || t.E2_NUM || '-' || t.E2_PARCELA || '-' || t.E2_TIPO
        || '-' || t.E2_FORNECE || t.E2_LOJA        AS AD_IDEXTERNO,
    COALESCE(e.CODEMP, '')                          AS CODEMP,
    COALESCE(sk.codparc, '')                        AS CODPARC,
    CASE WHEN sk.codparc IS NULL THEN
        CASE WHEN f.doc IS NULL OR f.doc = '' OR f.tipo = 'X' OR f.doc = '00000000000000'
             THEN 'SA2-' || t.EMP || '-' || t.E2_FORNECE || t.E2_LOJA ELSE f.doc END
    ELSE '' END                                     AS ID_EXTERNO_CODPARC,
    '-1'                                            AS RECDESP,
    t.E2_NUM                                        AS NUMNOTA,
    t.E2_PREFIXO                                    AS SERIENOTA,
    t.E2_PARCELA                                    AS DESDOBRAMENTO,
    dt(t.E2_EMISSAO)                                AS DTNEG,
    dt(t.E2_VENCREA)                                AS DTVENC,
    round(t.saldo, 2)                               AS VLRDESDOB,
    COALESCE(n.CODNAT, '')                          AS CODNAT,
    COALESCE(tp.CODTIPTIT, '')                      AS CODTIPTIT,
    t.E2_CODBAR                                     AS CODBARRA,
    'N'                                             AS PROVISAO,
    left(t.E2_HIST, 255)                            AS HISTORICO,
    -- apoio
    t.EMP                                           AS _EMPRESA,
    t.categoria                                     AS _CATEGORIA,
    round(t.saldo, 2)                               AS _VALOR,
    t.E2_NATUREZ                                    AS _NATUREZA_TOTVS,
    t.E2_TIPO                                       AS _TIPO_TOTVS,
    t.E2_MOEDA                                      AS _MOEDA,
    t.E2_TXMOEDA                                    AS _TAXA_MOEDA,
    concat_ws(' | ',
        CASE WHEN e.CODEMP IS NULL THEN 'empresa/filial sem de-para' END,
        CASE WHEN f.doc IS NULL THEN 'fornecedor não encontrado no cadastro' END,
        CASE WHEN n.CODNAT IS NULL THEN 'natureza ' || t.E2_NATUREZ || ' sem de-para' END,
        CASE WHEN tp.CODTIPTIT IS NULL THEN 'tipo ' || t.E2_TIPO || ' sem de-para' END,
        CASE WHEN t.categoria = 'MOEDA_ESTRANGEIRA' THEN 'moeda estrangeira: regra de conversão a definir' END
    )                                               AS _EXCECAO
FROM t
LEFT JOIN forn f ON f.EMP = t.EMP AND f.A2_COD = t.E2_FORNECE AND f.A2_LOJA = t.E2_LOJA
LEFT JOIN sk ON sk.doc = f.doc AND f.doc <> ''
LEFT JOIN dp_empresas e ON e.EMP = t.EMP AND (e.FILIAL = t.E2_FILIAL OR e.FILIAL = '')
LEFT JOIN dp_naturezas n ON n.NATUREZA_TOTVS = t.E2_NATUREZ
LEFT JOIN dp_tipos_titulo tp ON tp.CARTEIRA = 'PAGAR' AND tp.TIPO_TOTVS = t.E2_TIPO
ORDER BY t.EMP, t.categoria, t.E2_VENCREA
