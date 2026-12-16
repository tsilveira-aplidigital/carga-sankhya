/* =============================================================================
   07 — Totais de conferência do financeiro (só agregados: seguro para compartilhar)
   Os números daqui vão para docs/Conferencia_Ensaio_Financeiro.xlsx, coluna "Extração",
   e são comparados com o relatório do TOTVS, o CSV gerado e o Sankhya depois da carga.
   @CORTE igual ao usado nos scripts 02, 05 e 06.
   ============================================================================= */
DECLARE @CORTE char(8) = '20261231';

-- Contas a receber: por empresa e tipo
SELECT 'RECEBER' AS carteira, x.emp AS empresa, RTRIM(x.E1_TIPO) AS tipo,
       CASE WHEN RTRIM(x.E1_PREFIXO) = 'TRM' AND x.E1_VENCREA > @CORTE THEN 'HAAS_FUTURA' ELSE 'CARGA' END AS destino,
       COUNT(*) AS qtd_titulos, SUM(x.E1_SALDO) AS saldo
FROM (SELECT '01' AS emp, * FROM SE1010 WHERE D_E_L_E_T_ <> '*' AND E1_SALDO > 0
      UNION ALL
      SELECT '02', * FROM SE1020 WHERE D_E_L_E_T_ <> '*' AND E1_SALDO > 0) x
GROUP BY x.emp, RTRIM(x.E1_TIPO),
         CASE WHEN RTRIM(x.E1_PREFIXO) = 'TRM' AND x.E1_VENCREA > @CORTE THEN 'HAAS_FUTURA' ELSE 'CARGA' END
ORDER BY 2, 4, 3;

-- Contas a receber: aging dos títulos que vão para a carga
SELECT x.emp AS empresa,
       CASE WHEN x.E1_VENCREA <  @CORTE THEN '1-vencido'
            WHEN x.E1_VENCREA <= CONVERT(char(8), DATEADD(day, 30, CAST(@CORTE AS date)), 112) THEN '2-até 30 dias'
            ELSE '3-mais de 30 dias' END AS faixa,
       COUNT(*) AS qtd_titulos, SUM(x.E1_SALDO) AS saldo
FROM (SELECT '01' AS emp, * FROM SE1010 WHERE D_E_L_E_T_ <> '*' AND E1_SALDO > 0
      UNION ALL
      SELECT '02', * FROM SE1020 WHERE D_E_L_E_T_ <> '*' AND E1_SALDO > 0) x
WHERE NOT (RTRIM(x.E1_PREFIXO) = 'TRM' AND x.E1_VENCREA > @CORTE)
GROUP BY x.emp,
         CASE WHEN x.E1_VENCREA <  @CORTE THEN '1-vencido'
              WHEN x.E1_VENCREA <= CONVERT(char(8), DATEADD(day, 30, CAST(@CORTE AS date)), 112) THEN '2-até 30 dias'
              ELSE '3-mais de 30 dias' END
ORDER BY 1, 2;

-- Contas a pagar: por empresa, tipo e moeda
SELECT 'PAGAR' AS carteira, x.emp AS empresa, RTRIM(x.E2_TIPO) AS tipo, x.E2_MOEDA AS moeda,
       COUNT(*) AS qtd_titulos, SUM(x.E2_SALDO) AS saldo
FROM (SELECT '01' AS emp, * FROM SE2010 WHERE D_E_L_E_T_ <> '*' AND E2_SALDO > 0
      UNION ALL
      SELECT '02', * FROM SE2020 WHERE D_E_L_E_T_ <> '*' AND E2_SALDO > 0) x
GROUP BY x.emp, RTRIM(x.E2_TIPO), x.E2_MOEDA
ORDER BY 2, 3, 4;
