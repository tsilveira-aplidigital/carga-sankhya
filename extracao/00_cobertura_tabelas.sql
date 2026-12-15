/* =============================================================================
   00 — Cobertura: as tabelas que a carga precisa existem no dump, e com linhas?
   Banco: CC5QDY_184667_PR_PD (Protheus restaurado, ver docs/totvs do PRM)
   Só METADADO: nenhuma linha de cliente é lida. Seguro para rodar com agente de IA.

   Documentadas pela Red Rex em docs/totvs/tabelas: SA1 SA2 SB1 SB5 SBM SZ2 SE1 SED SE4 SZ3
   NÃO documentadas (o dump tem, mas ninguém olhou ainda): SE2 SE5 SA6 SE8 SB2 SB9 CT1 CT2 CQ1 CTT CN9 CNB
   ============================================================================= */
SELECT
    LEFT(t.name, 3)                  AS alias_protheus,
    SUBSTRING(t.name, 4, 2)          AS empresa,
    t.name                           AS tabela_fisica,
    SUM(p.rows)                      AS linhas_incl_excluidas
FROM sys.tables t
JOIN sys.partitions p ON p.object_id = t.object_id AND p.index_id IN (0, 1)
WHERE t.name IN (
    -- cadastros
    'SA1010','SA1020','SA2010','SA2020','SB1010','SB1020','SB5010','SB5020','SBM010','SBM020','SZ2010',
    -- financeiro
    'SE1010','SE1020','SE2010','SE2020','SE5010','SE5020','SA6010','SA6020','SE8010','SE8020','SED010','SED020','SZ3020',
    -- estoque e custo
    'SB2010','SB2020','SB9010','SB9020',
    -- contábil
    'CT1010','CT1020','CT2010','CT2020','CQ1010','CQ1020','CTT010','CTT020',
    -- gestão de contratos (confirma se o SIGAGCT foi usado)
    'CN9010','CN9020','CNB010','CNB020'
)
GROUP BY t.name
ORDER BY t.name;
