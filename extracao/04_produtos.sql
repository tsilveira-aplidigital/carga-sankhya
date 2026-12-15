/* =============================================================================
   04 — Produtos (TGFPRO) — DELTA, no padrão da TGFPRO de PRODUÇÃO
   Revisado em 15/12/2026 com a extração completa da produção (4.022 produtos, 433 campos):
   ver mapeamento/Perfil_TGFPRO_Producao.xlsx.

   Convenções que a produção já usa (e a carga precisa repetir):
   - AD_IDEXTERNO = código interno do TOTVS (B1_COD). Em produção, 1.907 serviços têm o
     sufixo "-S" e 1.455 não têm; 10 códigos existem nas duas formas. A regra do "-S" NÃO é
     dedutível do USOPROD: esta consulta devolve o código puro, e o merge com a exportação de
     produção decide — se já existe B1_COD ou B1_COD + '-S', usa a forma existente (atualização);
     se não existe nenhuma, é inclusão (regra do sufixo a confirmar).
   - REFERENCIA tem 15 caracteres: recebe o SKU truncado. O SKU completo vai em
     AD_REFERENCIA_COMPLETA (até 50) e é a chave de conciliação.
   - O SKU do fabricante NÃO é o B1_COD (B1_COD é o código interno, como mostra o
     AD_IDEXTERNO). A fonte do SKU é a base unificada de produtos: esta consulta devolve
     _SKU_A_PREENCHER vazio para ser completado no merge com a planilha.
   - CIENTIFICO tem 80 caracteres; o nome científico inteiro (B5_CEME) vai em AD_CIENTIFICO.
   - O fabricante vai em FABRICANTE (texto, B1_FABRIC). MARCA não é usada em produção.
   - Regras fiscais seguem o USOPROD (S serviço, R revenda), como em produção.
   - Os 97 campos constantes da produção estão em extracao/defaults_tgfpro.csv.
   - Campos da reforma (GRUPOIBSCBS, CODCLASTRIBNAC) estão vazios em produção: não
     preencher até o Fiscal/Sankhya definir a regra.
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
),
base AS (
    SELECT p.*, s.B5_CEME, s.B5_NBS,
           CASE WHEN RTRIM(p.B1_TIPO) = 'SV' THEN 'S' ELSE 'R' END AS uso,
           ROW_NUMBER() OVER (PARTITION BY RTRIM(p.B1_COD) ORDER BY p.emp, p.B1_FILIAL) AS rn  -- mesmo código nas 2 empresas: 1 produto
    FROM prod p
    LEFT JOIN compl s ON s.emp = p.emp AND s.B5_FILIAL = p.B1_FILIAL AND s.B5_COD = p.B1_COD
)
SELECT
    RTRIM(B1_COD)                            AS AD_IDEXTERNO,           -- forma final (com ou sem -S) no merge
    ''                                       AS REFERENCIA,              -- LEFT(SKU, 15) após o merge
    ''                                       AS AD_REFERENCIA_COMPLETA,  -- SKU completo após o merge
    RTRIM(B1_DESC)                           AS DESCRPROD,
    LEFT(RTRIM(B5_CEME), 80)                 AS CIENTIFICO,
    RTRIM(B5_CEME)                           AS AD_CIENTIFICO,           -- nunca truncar
    RTRIM(B1_FABRIC)                         AS FABRICANTE,
    uso                                      AS USOPROD,
    CASE WHEN uso = 'S' THEN 'SV' ELSE 'UN' END AS CODVOL,
    CASE WHEN uso = 'R' THEN REPLACE(RTRIM(B1_POSIPI), '.', '') ELSE '' END AS NCM,
    CASE WHEN uso = 'S' THEN RTRIM(B5_NBS)  ELSE '' END AS CODNBS,
    CASE WHEN uso = 'S' THEN RTRIM(B1_CODISS) ELSE '' END AS CODLST,
    CASE WHEN uso = 'S' THEN '0' ELSE RTRIM(B1_ORIGEM) END AS ORIGPROD,
    B1_OUTIMP                                AS MARGLUCRO,
    -- fiscais por USOPROD (valor dominante em produção: ver aba Campos do perfil)
    CASE WHEN uso = 'S' THEN 'S' ELSE 'N' END  AS TEMISS,
    CASE WHEN uso = 'S' THEN 'N' ELSE 'S' END  AS TEMICMS,
    CASE WHEN uso = 'S' THEN 'N' ELSE 'S' END  AS TEMIPIVENDA,
    CASE WHEN uso = 'S' THEN 'N' ELSE 'S' END  AS TEMIPICOMPRA,
    CASE WHEN uso = 'S' THEN 'N' ELSE 'S' END  AS CALCDIFAL,
    CASE WHEN uso = 'S' THEN '2' ELSE '0' END  AS TIPGTINNFE,
    CASE WHEN uso = 'S' THEN '09' ELSE '00' END AS TIPOITEMSPED,
    CASE WHEN uso = 'S' THEN '-1' ELSE '0' END  AS CSTIPIENT,
    CASE WHEN uso = 'S' THEN '-1' ELSE '50' END AS CSTIPISAI,
    CASE WHEN uso = 'S' THEN '' ELSE '5' END    AS CODIPI,
    CASE WHEN uso = 'S' THEN '' ELSE '999' END  AS CODENQIPISAI,
    CASE WHEN uso = 'S' THEN '' ELSE '999' END  AS CODENQIPIENT,
    CASE WHEN uso = 'S' THEN '100501' ELSE '' END AS CODTRIBMUNISS,     -- 93% dos serviços; conferir exceções com o Fiscal
    CASE WHEN uso = 'S' THEN '6203100' ELSE '' END AS CNAE,            -- 98% dos serviços; conferir exceções
    CASE WHEN uso = 'S' THEN '6' ELSE '3' END   AS DECVLR,
    CASE WHEN uso = 'S' THEN '10101000' ELSE '' END AS CODLOCALPADRAO,
    -- apoio à conferência (remover antes de importar)
    emp                                      AS _EMPRESA_TOTVS,
    RTRIM(B1_GRUPO)                          AS _GRUPO_TOTVS,            -- de-para → CODGRUPOPROD
    RTRIM(B1_TIPO)                           AS _TIPO_TOTVS,
    ''                                       AS _SKU_A_PREENCHER
FROM base
WHERE rn = 1
ORDER BY AD_IDEXTERNO;
