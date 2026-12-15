/* =============================================================================
   03 — Base dos contratos HaaS/SaaS da Content (TCSCON / TCSPSC / TCSPRE)
   Origem: títulos TRM com vencimento DEPOIS do corte em SE1020 (o cronograma pré-gerado)
   + SZ3020 (REVFINAL). Campos confirmados em docs/totvs/tabelas/SE1.md e SZ3.md.

   O Protheus NÃO tem "contrato" para o HaaS: tem as parcelas futuras. Esta consulta reconstrói
   o contrato a partir delas. É uma PROPOSTA a conferir com as planilhas de controle HaaS/SaaS
   (Jefferson) — as planilhas continuam sendo a referência do negócio.

   Agrupamento proposto:
   - Contrato (TCSCON)  = cliente + loja + revenda final
   - Item     (TCSPSC)  = part number + número de série dentro do contrato
   - Preço    (TCSPRE)  = valor da próxima parcela (já com o reajuste, se o título foi gerado com ele)
   @CORTE: 31/12/2026 na carga final; '20261027' no ensaio com o dump atual.
   ============================================================================= */
DECLARE @CORTE char(8) = '20261231';

WITH futuras AS (
    SELECT RTRIM(E1_CLIENTE) + RTRIM(E1_LOJA) AS cliente_loja,
           RTRIM(E1_XREVFIN)                  AS revenda_final,
           RTRIM(E1_PNUMBER)                  AS part_number,
           RTRIM(E1_SNUMBER)                  AS numero_serie,
           E1_VENCREA                         AS vencimento,
           E1_VALOR                           AS valor,
           RTRIM(E1_NATUREZ)                  AS natureza,
           ROW_NUMBER() OVER (PARTITION BY E1_CLIENTE, E1_LOJA, E1_XREVFIN, E1_PNUMBER, E1_SNUMBER
                              ORDER BY E1_VENCREA) AS ordem
    FROM SE1020
    WHERE D_E_L_E_T_ <> '*'
      AND RTRIM(E1_PREFIXO) = 'TRM'
      AND E1_SALDO > 0
      AND E1_VENCREA > @CORTE
)
SELECT
    f.cliente_loja                                AS CLIENTE_LOJA_TOTVS,
    RTRIM(c.A1_CGC)                               AS CNPJ_CLIENTE,          -- → CODPARC Sankhya
    f.revenda_final                               AS REVENDA_FINAL,
    'HAAS-' + f.cliente_loja + '-' + f.revenda_final AS CONTRATO_PROPOSTO,   -- → NUMCONTRATO / AD_IDEXTERNO
    f.part_number                                 AS PART_NUMBER,           -- → CODPROD via REFERENCIA (SKU)
    f.numero_serie                                AS NUMSERIE,
    MIN(CASE WHEN f.ordem = 1 THEN f.valor END)   AS VLRUNIT_PROXIMA_PARCELA,
    MIN(f.vencimento)                             AS PRIMEIRO_VENC_APOS_CORTE,
    MAX(f.vencimento)                             AS ULTIMO_VENC,           -- → DTTERMINO
    COUNT(*)                                      AS PARCELAS_RESTANTES,
    MIN(RIGHT(f.vencimento, 2))                   AS DIA_VENCIMENTO,        -- → DIAPAG
    COUNT(DISTINCT f.valor)                       AS VALORES_DIFERENTES,    -- > 1: há reajuste programado nas parcelas
    MIN(f.natureza)                               AS NATUREZA_TOTVS
FROM futuras f
LEFT JOIN SA1020 c ON c.D_E_L_E_T_ <> '*'
                  AND RTRIM(c.A1_COD) + RTRIM(c.A1_LOJA) = f.cliente_loja
GROUP BY f.cliente_loja, c.A1_CGC, f.revenda_final, f.part_number, f.numero_serie
ORDER BY CONTRATO_PROPOSTO, PART_NUMBER, NUMSERIE;
