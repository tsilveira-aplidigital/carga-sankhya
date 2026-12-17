-- TGFMBC — um lançamento de saldo de abertura por conta bancária, na data de corte.
-- Saldo = último saldo do TOTVS (SE8) até o corte. O valor que vale é o do EXTRATO:
-- a coluna _SALDO_TOTVS vai para a conferência com o extrato antes da carga.
WITH ult AS (
    SELECT *, row_number() OVER (PARTITION BY EMP, E8_FILIAL, E8_BANCO, E8_AGENCIA, E8_CONTA ORDER BY E8_DTSALAT DESC) AS rn
    FROM SE8 WHERE E8_DTSALAT <= '{CORTE}'
)
SELECT
    'SALDO-' || a.EMP || '-' || a.A6_COD || '-' || a.A6_AGENCIA || '-' || a.A6_NUMCON || '-{CORTE}' AS AD_IDEXTERNO,
    COALESCE(cb.CODCTABCOINT, '')                   AS CODCTABCOINT,
    '{TGFMBC_CODLANC}'                              AS CODLANC,
    '{TGFMBC_CODTIPOPER}'                           AS CODTIPOPER,
    '{TGFMBC_ORIGMOV}'                              AS ORIGMOV,
    '{CORTE_DDMMAAAA}'                              AS DTLANC,
    CASE WHEN num(u.E8_SALATUA) < 0 THEN '-1' ELSE '1' END AS RECDESP,
    round(abs(num(u.E8_SALATUA)), 2)                AS VLRLANC,
    'Saldo de abertura - migração TOTVS ' || '{CORTE_DDMMAAAA}' AS HISTORICO,
    -- apoio
    a.EMP                                           AS _EMPRESA,
    CASE WHEN a.A6_BLOCKED = '1' THEN 'CONTA_BLOQUEADA' ELSE 'CONTA_ATIVA' END AS _CATEGORIA,
    round(num(u.E8_SALATUA), 2)                     AS _VALOR,
    a.A6_COD || '/' || a.A6_AGENCIA || '/' || a.A6_NUMCON AS _CONTA_TOTVS,
    a.A6_NOME                                       AS _NOME_CONTA,
    dt(u.E8_DTSALAT)                                AS _DATA_SALDO_TOTVS,
    concat_ws(' | ',
        CASE WHEN cb.CODCTABCOINT IS NULL THEN 'conta sem de-para' END,
        CASE WHEN u.E8_DTSALAT IS NULL THEN 'sem saldo no TOTVS até o corte' END,
        CASE WHEN '{TGFMBC_CODLANC}' = '' OR '{TGFMBC_CODTIPOPER}' = '' THEN 'parâmetros de saldo inicial não informados (mapeamento/parametros.csv)' END
    )                                               AS _EXCECAO
FROM SA6 a
LEFT JOIN ult u ON u.rn = 1 AND u.EMP = a.EMP AND u.E8_FILIAL = a.A6_FILIAL
               AND u.E8_BANCO = a.A6_COD AND u.E8_AGENCIA = a.A6_AGENCIA AND u.E8_CONTA = a.A6_NUMCON
LEFT JOIN dp_contas_bancarias cb ON cb.EMP = a.EMP AND cb.BANCO = a.A6_COD AND cb.AGENCIA = a.A6_AGENCIA AND cb.CONTA = a.A6_NUMCON
ORDER BY a.EMP, a.A6_COD, a.A6_AGENCIA, a.A6_NUMCON
