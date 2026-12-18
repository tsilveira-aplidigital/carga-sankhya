/* =============================================================================
   Cadastros de referência do Sankhya (produção) para cruzar com o TOTVS e
   sugerir os de-paras automaticamente.
   Rodar cada consulta no Construtor de Consultas / DbExplorer (sintaxe Oracle) e
   exportar o resultado em Excel ou CSV com o NOME indicado, na pasta dados\sankhya\.
   ============================================================================= */

-- empresas.xlsx  (CODEMP x CNPJ: separa Aplidigital e Content)
SELECT CODEMP, NOMEFANTASIA, RAZAOSOCIAL, CGC FROM TSIEMP ORDER BY CODEMP;

-- naturezas.xlsx  (plano de naturezas já configurado)
SELECT * FROM TGFNAT ORDER BY CODNAT;

-- contas.xlsx  (contas bancárias e caixas: CODCTABCOINT é o que o financeiro usa)
SELECT * FROM TSICTA ORDER BY CODCTABCOINT;

-- tipos_titulo.xlsx  (tipos de título / formas de cobrança)
SELECT * FROM TGFTIT ORDER BY CODTIPTIT;

-- centros_resultado.xlsx
SELECT * FROM TSICUS ORDER BY CODCENCUS;

-- parceiros.xlsx  (parceiros já cadastrados: cruzamento por CNPJ/CPF)
SELECT CODPARC, NOMEPARC, RAZAOSOCIAL, CGC_CPF, TIPPESSOA, CLIENTE, FORNECEDOR, ATIVO, AD_IDEXTERNO
FROM TGFPAR ORDER BY CODPARC;   -- se AD_IDEXTERNO não existir em TGFPAR, retire a coluna
