/* =============================================================================
   04 — Produtos (TGFPRO) a partir de SB1 + SB5 + SZ2, para conferir o DELTA
   Campos confirmados em docs/totvs/tabelas/SB1.md, SB5.md e SZ2.md.
   A carga de produtos já foi feita em nov/dez/2026: esta extração serve para achar o que
   entrou ou mudou no TOTVS depois daquela base, comparando com a exportação atual da TGFPRO
   por REFERENCIA (SKU).

   - SB1 é EXCLUSIVA por filial: SB5 liga por filial + código.
   - B1_COD é o part number na maioria (mapeamento.md §4) → REFERENCIA.
   - B5_CEME (nome científico, 100%) → CIENTIFICO / AD_CIENTIFICO. NUNCA truncar.
   - B1_OUTIMP ("Outros Imp %", fator de internação) → MARGLUCRO (decisão de nov/2026).
   - 21.608 dos 25.612 produtos da empresa 01 estão bloqueados: só ativos (B1_MSBLQL <> '1').
   ============================================================================= */
WITH prod AS (
    SELECT '01' AS emp, * FROM SB1010 WHERE D_E_L_E_T_ <> '*' AND B1_MSBLQL <> '1'
    UNION ALL
    SELECT '02', * FROM SB1020 WHERE D_E_L_E_T_ <> '*' AND B1_MSBLQL <> '1'
),
compl AS (
    SELECT '01' AS emp, B5_FILIAL, B5_COD, B5_CEME, B5_NBS FROM SB5010 WHERE D_E_L_E_T_ <> '*'
    UNION ALL
    SELECT '02', B5_FILIAL, B5_COD, B5_CEME, B5_NBS FROM SB5020 WHERE D_E_L_E_T_ <> '*'
)
SELECT
    p.emp + '-' + RTRIM(p.B1_FILIAL) + '-' + RTRIM(p.B1_COD) AS AD_IDEXTERNO,
    RTRIM(p.B1_COD)                         AS REFERENCIA,
    RTRIM(p.B1_DESC)                        AS DESCRPROD,
    RTRIM(s.B5_CEME)                        AS CIENTIFICO,
    RTRIM(p.B1_TIPO)                        AS TIPO_TOTVS,      -- PA → USOPROD R; SV → S (regra Apli)
    CASE WHEN RTRIM(p.B1_TIPO) = 'SV' THEN 'S' ELSE 'R' END AS USOPROD,
    RTRIM(p.B1_UM)                          AS CODVOL,
    REPLACE(RTRIM(p.B1_POSIPI), '.', '')    AS NCM,
    RTRIM(s.B5_NBS)                         AS CODNBS,
    RTRIM(p.B1_ORIGEM)                      AS ORIGPROD,
    RTRIM(p.B1_CODISS)                      AS CODLST,
    p.B1_OUTIMP                             AS MARGLUCRO,
    RTRIM(z.Z2_NOMFAB)                      AS MARCA,
    RTRIM(p.B1_GRUPO)                       AS GRUPO_TOTVS     -- de-para SBM → CODGRUPOPROD
FROM prod p
LEFT JOIN compl s ON s.emp = p.emp AND s.B5_FILIAL = p.B1_FILIAL AND s.B5_COD = p.B1_COD
LEFT JOIN SZ2010 z ON z.D_E_L_E_T_ <> '*' AND z.Z2_CODFAB = p.B1_CODFAB
ORDER BY REFERENCIA;
