/* =============================================================================
   06 — Contas bancárias e saldo de abertura (TGFMBC, um lançamento por conta)
   Origem: SA6 (cadastro de bancos/contas) + SE8 (saldo bancário diário).

   ATENÇÃO: SA6 e SE8 NÃO foram documentadas pela Red Rex. Campos do dicionário PADRÃO
   do Protheus: confirmar com 00_cobertura_tabelas.sql e com o gerador de documentação.

   O saldo que vale para a implantação é o do EXTRATO do banco na data de corte, não o do
   TOTVS. Esta consulta mostra o saldo do TOTVS para a CONCILIAÇÃO: diferença entre TOTVS e
   extrato = lançamentos não conciliados, que precisam ser listados antes da virada.
   @CORTE: data de corte (ensaio com o dump: '20261027').
   ============================================================================= */
DECLARE @CORTE char(8) = '20261231';

WITH contas AS (
    SELECT '01' AS emp, A6_FILIAL, A6_COD, A6_AGENCIA, A6_NUMCON, A6_NOME, A6_BLOCKED
    FROM SA6010 WHERE D_E_L_E_T_ <> '*'
    UNION ALL
    SELECT '02', A6_FILIAL, A6_COD, A6_AGENCIA, A6_NUMCON, A6_NOME, A6_BLOCKED
    FROM SA6020 WHERE D_E_L_E_T_ <> '*'
),
saldos AS (
    SELECT '01' AS emp, E8_FILIAL, E8_BANCO, E8_AGENCIA, E8_CONTA, E8_DTSALAT, E8_SALATUA FROM SE8010 WHERE D_E_L_E_T_ <> '*'
    UNION ALL
    SELECT '02', E8_FILIAL, E8_BANCO, E8_AGENCIA, E8_CONTA, E8_DTSALAT, E8_SALATUA FROM SE8020 WHERE D_E_L_E_T_ <> '*'
),
ultimo AS (   -- último saldo registrado até o corte, por conta
    SELECT s.*, ROW_NUMBER() OVER (PARTITION BY s.emp, s.E8_FILIAL, s.E8_BANCO, s.E8_AGENCIA, s.E8_CONTA
                                   ORDER BY s.E8_DTSALAT DESC) AS rn
    FROM saldos s WHERE s.E8_DTSALAT <= @CORTE
)
SELECT
    c.emp                                   AS EMPRESA_TOTVS,
    RTRIM(c.A6_FILIAL)                      AS FILIAL_TOTVS,
    RTRIM(c.A6_COD)                         AS BANCO,
    RTRIM(c.A6_AGENCIA)                     AS AGENCIA,
    RTRIM(c.A6_NUMCON)                      AS CONTA,
    RTRIM(c.A6_NOME)                        AS NOME_CONTA,
    RTRIM(c.A6_BLOCKED)                     AS BLOQUEADA,
    u.E8_DTSALAT                            AS DATA_SALDO_TOTVS,
    u.E8_SALATUA                            AS SALDO_TOTVS,
    ''                                      AS CODCTABCOINT_SANKHYA,   -- de-para: preencher (conta já cadastrada no Sankhya)
    NULL                                    AS SALDO_EXTRATO,          -- preencher pelo extrato do banco na data de corte
    NULL                                    AS DIFERENCA               -- SALDO_EXTRATO - SALDO_TOTVS → pendências de conciliação
FROM contas c
LEFT JOIN ultimo u ON u.rn = 1 AND u.emp = c.emp AND u.E8_FILIAL = c.A6_FILIAL
                  AND u.E8_BANCO = c.A6_COD AND u.E8_AGENCIA = c.A6_AGENCIA AND u.E8_CONTA = c.A6_NUMCON
ORDER BY c.emp, c.A6_COD, c.A6_AGENCIA, c.A6_NUMCON;
