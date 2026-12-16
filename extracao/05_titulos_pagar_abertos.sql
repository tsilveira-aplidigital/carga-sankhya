/* =============================================================================
   05 — Títulos a pagar em aberto (base da carga TGFFIN, RECDESP = -1)
   Origem: SE2010 (ApliDigital) e SE2020 (Content).

   ATENÇÃO: a SE2 NÃO foi documentada pela Red Rex. Os campos abaixo são do dicionário
   PADRÃO do Protheus. Antes do ensaio: rodar 00_cobertura_tabelas.sql e incluir SE2 no
   gerador de documentação da Red Rex (lista GRUPOS) para confirmar nomes e preenchimento.

   Pontos de atenção do contas a pagar:
   - Fornecedores estrangeiros (A2_TIPO = 'X') têm títulos em moeda estrangeira:
     E2_MOEDA / E2_TXMOEDA definem como o saldo entra no Sankhya (decisão do Financeiro).
   - Impostos retidos (PIS/COF/CSL/IRF/ISS/INSS) viram títulos próprios contra o governo:
     categoria IMPOSTO_RETIDO, tratar à parte.
   - PA (pagamento antecipado) é crédito com o fornecedor: categoria ADIANTAMENTO.
   @CORTE: data de corte da posição (ensaio com o dump: '20261027').
   ============================================================================= */
DECLARE @CORTE char(8) = '20261231';

WITH titulos AS (
    SELECT '01' AS emp, * FROM SE2010 WHERE D_E_L_E_T_ <> '*' AND E2_SALDO > 0
    UNION ALL
    SELECT '02', * FROM SE2020 WHERE D_E_L_E_T_ <> '*' AND E2_SALDO > 0
)
SELECT
    t.emp                                         AS EMPRESA_TOTVS,
    RTRIM(t.E2_FILIAL)                            AS FILIAL_TOTVS,
    t.emp + '-' + RTRIM(t.E2_FILIAL) + '-' + RTRIM(t.E2_PREFIXO) + '-' + RTRIM(t.E2_NUM)
        + '-' + RTRIM(t.E2_PARCELA) + '-' + RTRIM(t.E2_TIPO) + '-' + RTRIM(t.E2_FORNECE) + RTRIM(t.E2_LOJA)
                                                  AS AD_IDEXTERNO,       -- chave única da SE2 inclui o fornecedor
    CASE
        WHEN RTRIM(t.E2_TIPO) IN ('TX','PIS','COF','CSL','IRF','ISS','INS','INSS') THEN 'IMPOSTO_RETIDO'
        WHEN RTRIM(t.E2_TIPO) IN ('PA','NDF')                              THEN 'ADIANTAMENTO_OU_DEVOLUCAO'
        WHEN t.E2_MOEDA > 1                                                THEN 'MOEDA_ESTRANGEIRA'
        ELSE 'NORMAL'
    END                                           AS CATEGORIA,
    RTRIM(t.E2_PREFIXO)                           AS PREFIXO,
    RTRIM(t.E2_NUM)                               AS NUMERO,
    RTRIM(t.E2_PARCELA)                           AS PARCELA,
    RTRIM(t.E2_TIPO)                              AS TIPO,
    RTRIM(f.A2_CGC)                               AS CNPJ_FORNECEDOR,    -- liga ao parceiro
    RTRIM(f.A2_TIPO)                              AS TIPO_FORNECEDOR,    -- X = estrangeiro
    RTRIM(t.E2_FORNECE) + RTRIM(t.E2_LOJA)        AS FORNECEDOR_LOJA_TOTVS,
    t.E2_EMISSAO                                  AS DTEMISSAO,
    t.E2_VENCREA                                  AS DTVENC,
    t.E2_VALOR                                    AS VLRORIGINAL,
    t.E2_SALDO                                    AS VLRSALDO,
    t.E2_MOEDA                                    AS MOEDA,
    t.E2_TXMOEDA                                  AS TAXA_MOEDA,
    RTRIM(t.E2_NATUREZ)                           AS NATUREZA_TOTVS,
    RTRIM(t.E2_PORTADO)                           AS BANCO_PAGADOR,
    RTRIM(t.E2_CODBAR)                            AS CODIGO_BARRAS,      -- boleto do fornecedor, se houver
    RTRIM(t.E2_HIST)                              AS HISTORICO
FROM titulos t
LEFT JOIN (SELECT '01' AS emp, A2_COD, A2_LOJA, A2_CGC, A2_TIPO FROM SA2010 WHERE D_E_L_E_T_ <> '*'
           UNION ALL
           SELECT '02', A2_COD, A2_LOJA, A2_CGC, A2_TIPO FROM SA2020 WHERE D_E_L_E_T_ <> '*') f
       ON f.emp = t.emp AND f.A2_COD = t.E2_FORNECE AND f.A2_LOJA = t.E2_LOJA
ORDER BY t.emp, CATEGORIA, t.E2_VENCREA;
