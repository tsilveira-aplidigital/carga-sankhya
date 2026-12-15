/* =============================================================================
   01 — Parceiros (TGFPAR) a partir de SA1 (clientes) + SA2 (fornecedores)
   Destino: templates-sankhya/cadastros/TABELA_PARCEIROS_..._Todas_colunas/parceiros.csv
   Campos confirmados em docs/totvs/tabelas/SA1.md e SA2.md (PRM, branch homolog).

   Regras:
   - Duas empresas: 010 = ApliDigital, 020 = Content. Cadastro é compartilhado entre filiais.
   - Exclusão lógica: D_E_L_E_T_ <> '*'. Texto char com espaços: RTRIM em tudo.
   - Um parceiro por CNPJ/CPF: quem está em SA1 e SA2 vira CLIENTE = S e FORNECEDOR = S.
   - AD_IDEXTERNO = CNPJ/CPF (só dígitos). Sem documento ou estrangeiro (A2_TIPO = 'X'):
     chave do legado <alias>-<empresa>-<cod><loja>.
   - ATIVO: *_MSBLQL = '1' → N. Se o documento tem um cadastro ativo, o parceiro é ativo.
   - O número vem junto do logradouro em *_END ("RUA X, 123"): separado após a última vírgula.
   - SAÍDA COMPLETA. O delta (só o que falta ou mudou no Sankhya) sai da comparação com a
     exportação atual da TGFPAR, por CGC_CPF.
   ============================================================================= */
WITH origem AS (
    SELECT 'SA1' AS alias, '01' AS emp, RTRIM(A1_COD) AS cod, RTRIM(A1_LOJA) AS loja,
           RTRIM(A1_CGC) AS doc, RTRIM(A1_PESSOA) AS pessoa,
           RTRIM(A1_NOME) AS razao, RTRIM(A1_NREDUZ) AS fantasia,
           RTRIM(A1_INSCR) AS ie, RTRIM(A1_INSCRM) AS im,
           RTRIM(A1_END) AS ender, RTRIM(A1_COMPLEM) AS compl, RTRIM(A1_BAIRRO) AS bairro,
           RTRIM(A1_COD_MUN) AS cod_mun, RTRIM(A1_MUN) AS mun, RTRIM(A1_EST) AS uf, RTRIM(A1_CEP) AS cep,
           RTRIM(A1_DDD) AS ddd, RTRIM(A1_TEL) AS tel, RTRIM(A1_EMAIL) AS email,
           RTRIM(A1_MSBLQL) AS bloq, 1 AS eh_cliente, 0 AS eh_fornec
    FROM SA1010 WHERE D_E_L_E_T_ <> '*'
    UNION ALL
    SELECT 'SA1','02', RTRIM(A1_COD), RTRIM(A1_LOJA), RTRIM(A1_CGC), RTRIM(A1_PESSOA),
           RTRIM(A1_NOME), RTRIM(A1_NREDUZ), RTRIM(A1_INSCR), RTRIM(A1_INSCRM),
           RTRIM(A1_END), RTRIM(A1_COMPLEM), RTRIM(A1_BAIRRO), RTRIM(A1_COD_MUN), RTRIM(A1_MUN),
           RTRIM(A1_EST), RTRIM(A1_CEP), RTRIM(A1_DDD), RTRIM(A1_TEL), RTRIM(A1_EMAIL),
           RTRIM(A1_MSBLQL), 1, 0
    FROM SA1020 WHERE D_E_L_E_T_ <> '*'
    UNION ALL
    SELECT 'SA2','01', RTRIM(A2_COD), RTRIM(A2_LOJA), RTRIM(A2_CGC), RTRIM(A2_TIPO),
           RTRIM(A2_NOME), RTRIM(A2_NREDUZ), RTRIM(A2_INSCR), RTRIM(A2_INSCRM),
           RTRIM(A2_END), RTRIM(A2_COMPLEM), RTRIM(A2_BAIRRO), RTRIM(A2_COD_MUN), RTRIM(A2_MUN),
           RTRIM(A2_EST), RTRIM(A2_CEP), RTRIM(A2_DDD), RTRIM(A2_TEL), RTRIM(A2_EMAIL),
           RTRIM(A2_MSBLQL), 0, 1
    FROM SA2010 WHERE D_E_L_E_T_ <> '*'
    UNION ALL
    SELECT 'SA2','02', RTRIM(A2_COD), RTRIM(A2_LOJA), RTRIM(A2_CGC), RTRIM(A2_TIPO),
           RTRIM(A2_NOME), RTRIM(A2_NREDUZ), RTRIM(A2_INSCR), RTRIM(A2_INSCRM),
           RTRIM(A2_END), RTRIM(A2_COMPLEM), RTRIM(A2_BAIRRO), RTRIM(A2_COD_MUN), RTRIM(A2_MUN),
           RTRIM(A2_EST), RTRIM(A2_CEP), RTRIM(A2_DDD), RTRIM(A2_TEL), RTRIM(A2_EMAIL),
           RTRIM(A2_MSBLQL), 0, 1
    FROM SA2020 WHERE D_E_L_E_T_ <> '*'
),
chave AS (
    SELECT o.*,
           CASE WHEN o.doc = '' OR o.pessoa = 'X' OR o.doc = '00000000000000'
                THEN o.alias + '-' + o.emp + '-' + o.cod + o.loja
                ELSE o.doc END AS id_externo
    FROM origem o
),
agrupado AS (
    SELECT id_externo,
           MAX(eh_cliente) AS cli, MAX(eh_fornec) AS forn,
           MAX(CASE WHEN bloq <> '1' THEN 1 ELSE 0 END) AS algum_ativo,
           COUNT(*) AS cadastros_no_totvs
    FROM chave GROUP BY id_externo
),
representante AS (   -- um cadastro escolhido por documento: ativo > cliente > empresa 01 > menor código
    SELECT c.*, ROW_NUMBER() OVER (PARTITION BY c.id_externo
             ORDER BY CASE WHEN c.bloq <> '1' THEN 0 ELSE 1 END, c.alias, c.emp, c.cod, c.loja) AS rn
    FROM chave c
)
SELECT
    r.id_externo                                                   AS AD_IDEXTERNO,
    CASE WHEN a.algum_ativo = 1 THEN 'S' ELSE 'N' END              AS ATIVO,
    CASE WHEN a.cli  = 1 THEN 'S' ELSE 'N' END                     AS CLIENTE,
    CASE WHEN a.forn = 1 THEN 'S' ELSE 'N' END                     AS FORNECEDOR,
    LEFT(COALESCE(NULLIF(r.fantasia, ''), r.razao), 40)            AS NOMEPARC,    -- conferir tamanho no Sankhya
    r.razao                                                        AS RAZAOSOCIAL,
    CASE WHEN r.pessoa = 'F' THEN 'F' ELSE 'J' END                 AS TIPPESSOA,   -- estrangeiro: confirmar código com a Sankhya
    CASE WHEN r.pessoa = 'X' THEN '' ELSE r.doc END                AS CGC_CPF,
    r.ie                                                           AS IDENTINSCESTAD,
    r.im                                                           AS INSCMUN,
    r.cep                                                          AS CEP,
    CASE WHEN CHARINDEX(',', r.ender) > 0
         THEN LTRIM(RIGHT(r.ender, CHARINDEX(',', REVERSE(r.ender)) - 1))
         ELSE 'S/N' END                                            AS NUMEND,
    r.compl                                                        AS COMPLEMENTO,
    r.email                                                        AS EMAIL,
    LTRIM(r.ddd + ' ' + r.tel)                                     AS TELEFONE,
    -- colunas de apoio (remover antes de importar): ajudam a conferir e a montar o delta
    r.alias + '-' + r.emp + '-' + r.cod + r.loja                   AS _ORIGEM_ESCOLHIDA,
    a.cadastros_no_totvs                                           AS _QTD_CADASTROS_TOTVS,
    r.mun + '/' + r.uf                                             AS _MUNICIPIO_UF,
    r.bairro                                                       AS _BAIRRO
FROM representante r
JOIN agrupado a ON a.id_externo = r.id_externo
WHERE r.rn = 1
ORDER BY r.id_externo;
