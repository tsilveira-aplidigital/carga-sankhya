-- TGFPAR — um parceiro por CNPJ/CPF a partir de clientes (SA1) e fornecedores (SA2).
-- AD_IDEXTERNO = documento só com dígitos; sem documento ou estrangeiro: <alias>-<emp>-<cod><loja>.
-- Se a exportação do Sankhya (SK_TGFPAR) tiver o documento, preenche CODPARC → atualização.
WITH origem AS (
    SELECT 'SA1' AS alias, EMP, A1_COD AS cod, A1_LOJA AS loja, dig(A1_CGC) AS doc, A1_PESSOA AS pessoa,
           A1_NOME AS razao, A1_NREDUZ AS fantasia, A1_INSCR AS ie, A1_INSCRM AS im,
           A1_END AS ender, A1_COMPLEM AS compl, A1_BAIRRO AS bairro, A1_MUN AS mun, A1_EST AS uf,
           dig(A1_CEP) AS cep, dig(A1_DDD) AS ddd, dig(A1_TEL) AS tel, A1_EMAIL AS email, A1_MSBLQL AS bloq,
           1 AS eh_cli, 0 AS eh_forn
    FROM SA1
    UNION ALL
    SELECT 'SA2', EMP, A2_COD, A2_LOJA, dig(A2_CGC), A2_TIPO,
           A2_NOME, A2_NREDUZ, A2_INSCR, A2_INSCRM,
           A2_END, A2_COMPLEM, A2_BAIRRO, A2_MUN, A2_EST,
           dig(A2_CEP), dig(A2_DDD), dig(A2_TEL), A2_EMAIL, A2_MSBLQL,
           0, 1
    FROM SA2
),
chave AS (
    SELECT *, CASE WHEN doc = '' OR pessoa = 'X' OR doc = '00000000000000'
                   THEN alias || '-' || EMP || '-' || cod || loja ELSE doc END AS id_externo
    FROM origem
),
agrupado AS (
    SELECT id_externo, max(eh_cli) AS cli, max(eh_forn) AS forn,
           max(CASE WHEN bloq <> '1' THEN 1 ELSE 0 END) AS algum_ativo, count(*) AS qtd
    FROM chave GROUP BY id_externo
),
rep AS (
    SELECT *, row_number() OVER (PARTITION BY id_externo
              ORDER BY CASE WHEN bloq <> '1' THEN 0 ELSE 1 END, alias, EMP, cod, loja) AS rn
    FROM chave
),
sk AS (
    SELECT dig(CGC_CPF) AS doc, min(CODPARC) AS codparc, count(*) AS qtd_sk
    FROM SK_TGFPAR WHERE dig(CGC_CPF) <> '' GROUP BY dig(CGC_CPF)
)
SELECT
    r.id_externo                                                AS AD_IDEXTERNO,
    COALESCE(sk.codparc, '')                                    AS CODPARC,
    CASE WHEN a.algum_ativo = 1 THEN 'S' ELSE 'N' END           AS ATIVO,
    CASE WHEN a.cli = 1 THEN 'S' ELSE 'N' END                   AS CLIENTE,
    CASE WHEN a.forn = 1 THEN 'S' ELSE 'N' END                  AS FORNECEDOR,
    left(COALESCE(NULLIF(r.fantasia, ''), r.razao), 40)         AS NOMEPARC,
    r.razao                                                     AS RAZAOSOCIAL,
    CASE WHEN r.pessoa = 'F' THEN 'F' ELSE 'J' END              AS TIPPESSOA,
    CASE WHEN r.pessoa = 'X' THEN '' ELSE r.doc END             AS CGC_CPF,
    r.ie                                                        AS IDENTINSCESTAD,
    r.im                                                        AS INSCMUN,
    r.cep                                                       AS CEP,
    CASE WHEN strpos(r.ender, ',') > 0 THEN trim(split_part(r.ender, ',', -1)) ELSE 'S/N' END AS NUMEND,
    r.compl                                                     AS COMPLEMENTO,
    r.email                                                     AS EMAIL,
    trim(r.ddd || ' ' || r.tel)                                 AS TELEFONE,
    -- apoio
    r.EMP                                                       AS _EMPRESA,
    CASE WHEN sk.codparc IS NULL THEN 'INCLUIR' ELSE 'ATUALIZAR' END AS _CATEGORIA,
    r.alias || '-' || r.EMP || '-' || r.cod || r.loja           AS _ORIGEM,
    a.qtd                                                       AS _CADASTROS_TOTVS,
    r.mun || '/' || r.uf                                        AS _MUNICIPIO_UF,
    0.0                                                         AS _VALOR,
    concat_ws(' | ',
        CASE WHEN r.razao = '' THEN 'sem razão social' END,
        CASE WHEN r.cep = '' AND r.pessoa <> 'X' THEN 'sem CEP' END,
        CASE WHEN COALESCE(sk.qtd_sk, 0) > 1 THEN 'documento duplicado no Sankhya' END
    )                                                           AS _EXCECAO
FROM rep r
JOIN agrupado a ON a.id_externo = r.id_externo
LEFT JOIN sk ON sk.doc = r.doc AND r.doc <> ''
WHERE r.rn = 1
ORDER BY r.id_externo
