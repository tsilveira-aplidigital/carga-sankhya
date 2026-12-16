/* =============================================================================
   02 — Títulos a receber em aberto (base da carga TGFFIN — template ainda NÃO recebido)
   Origem: SE1010 (ApliDigital) e SE1020 (Content). Campos confirmados em docs/totvs/tabelas/SE1.md.

   Achado da doc da Red Rex (mapeamento.md §5.6): a Content tem ~297 mil títulos, 276 mil com
   prefixo TRM e tipo FT. É a cobrança recorrente de HaaS/locação, gerada ANTECIPADAMENTE
   (vencimentos até 11/2029), com part number, número de série e revenda final no título.
   Por isso cada título recebe uma CATEGORIA: os TRM com vencimento depois do corte NÃO são
   título a carregar — são o cronograma do contrato (ver 03_base_contratos_haas.sql).
   Carregar os dois geraria cobrança em dobro.

   @CORTE: 31/12/2026 na carga final. No ensaio com o dump de 27/10, usar '20261027'.
   ============================================================================= */
DECLARE @CORTE char(8) = '20261231';

WITH titulos AS (
    SELECT '01' AS emp, * FROM SE1010 WHERE D_E_L_E_T_ <> '*' AND E1_SALDO > 0
    UNION ALL
    SELECT '02', * FROM SE1020 WHERE D_E_L_E_T_ <> '*' AND E1_SALDO > 0
)
SELECT
    t.emp                                         AS EMPRESA_TOTVS,      -- de-para → CODEMP Sankhya
    RTRIM(t.E1_FILIAL)                            AS FILIAL_TOTVS,
    t.emp + '-' + RTRIM(t.E1_FILIAL) + '-' + RTRIM(t.E1_PREFIXO) + '-' + RTRIM(t.E1_NUM)
        + '-' + RTRIM(t.E1_PARCELA) + '-' + RTRIM(t.E1_TIPO) AS AD_IDEXTERNO,   -- chave única do SE1
    CASE
        WHEN RTRIM(t.E1_TIPO) IN ('PIS','COF','CSL','IRF','IR-')        THEN 'IMPOSTO_ABATIMENTO'
        WHEN RTRIM(t.E1_TIPO) IN ('RA','NCC')                           THEN 'CREDITO_DO_CLIENTE'
        WHEN RTRIM(t.E1_PREFIXO) = 'TRM' AND t.E1_VENCREA >  @CORTE     THEN 'HAAS_PARCELA_FUTURA'
        WHEN RTRIM(t.E1_PREFIXO) = 'TRM'                                THEN 'HAAS_VENCIDA_ATE_CORTE'
        WHEN RTRIM(t.E1_TIPO) = 'NF'                                    THEN 'NOTA_DE_VENDA'
        ELSE 'OUTROS'
    END                                           AS CATEGORIA,
    RTRIM(t.E1_PREFIXO)                           AS PREFIXO,
    RTRIM(t.E1_NUM)                               AS NUMERO,
    RTRIM(t.E1_PARCELA)                           AS PARCELA,
    RTRIM(t.E1_TIPO)                              AS TIPO,
    RTRIM(c.A1_CGC)                               AS CNPJ_CLIENTE,       -- liga ao parceiro (AD_IDEXTERNO da TGFPAR)
    RTRIM(t.E1_CLIENTE) + RTRIM(t.E1_LOJA)        AS CLIENTE_LOJA_TOTVS,
    t.E1_EMISSAO                                  AS DTEMISSAO,
    t.E1_VENCREA                                  AS DTVENC,
    t.E1_VALOR                                    AS VLRORIGINAL,
    t.E1_SALDO                                    AS VLRSALDO,           -- carregar o SALDO, não o valor original
    t.E1_SDACRES                                  AS SALDO_ACRESCIMO,
    t.E1_SDDECRE                                  AS SALDO_DECRESCIMO,
    t.E1_SALDO + t.E1_SDACRES - t.E1_SDDECRE      AS VLRSALDO_LIQUIDO,   -- regra a validar com o Financeiro
    RTRIM(t.E1_TITPAI)                            AS TITULO_PAI,         -- abatimentos (PIS/COF/CSL/IRF) apontam para o título pai
    t.E1_MOEDA                                    AS MOEDA,
    RTRIM(t.E1_SITUACA)                           AS SITUACAO_COBRANCA,  -- 0 carteira, 1 cobrança simples
    RTRIM(t.E1_NUMBOR)                            AS BORDERO,
    RTRIM(t.E1_NATUREZ)                           AS NATUREZA_TOTVS,     -- de-para SED → CODNAT
    RTRIM(t.E1_PORTADO)                           AS BANCO,
    RTRIM(t.E1_AGEDEP)                            AS AGENCIA,
    RTRIM(t.E1_CONTA)                             AS CONTA,
    RTRIM(t.E1_NUMBCO)                            AS NOSSO_NUMERO,       -- preservar: o retorno CNAB baixa por ele
    RTRIM(t.E1_XNUMBCO)                           AS NOSSO_NUMERO_AUX,
    RTRIM(t.E1_IDCNAB)                            AS ID_CNAB,
    RTRIM(t.E1_PNUMBER)                           AS PART_NUMBER,        -- HaaS (Content)
    RTRIM(t.E1_SNUMBER)                           AS NUMERO_SERIE,       -- HaaS (Content)
    RTRIM(t.E1_XREVFIN)                           AS REVENDA_FINAL,      -- HaaS (Content)
    RTRIM(t.E1_HIST)                              AS HISTORICO
FROM titulos t
LEFT JOIN (SELECT '01' AS emp, A1_COD, A1_LOJA, A1_CGC FROM SA1010 WHERE D_E_L_E_T_ <> '*'
           UNION ALL
           SELECT '02', A1_COD, A1_LOJA, A1_CGC FROM SA1020 WHERE D_E_L_E_T_ <> '*') c
       ON c.emp = t.emp AND c.A1_COD = t.E1_CLIENTE AND c.A1_LOJA = t.E1_LOJA
ORDER BY t.emp, CATEGORIA, t.E1_VENCREA;

/* Resumo para conferência com o Financeiro (só agregado, seguro para compartilhar):
SELECT EMPRESA_TOTVS, CATEGORIA, COUNT(*) qtd, SUM(VLRSALDO) saldo FROM (<consulta acima>) x
GROUP BY EMPRESA_TOTVS, CATEGORIA ORDER BY 1, 2;
*/
