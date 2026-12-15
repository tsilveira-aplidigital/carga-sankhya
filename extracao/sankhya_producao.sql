/* =============================================================================
   Extrações de PRODUÇÃO do Sankhya para fechar o inventário de campos
   Rodar no DbExplorer (sintaxe Oracle). Salvar cada resultado em Excel com o NOME DA
   TABELA (TGFPAR.xlsx, TCSCON.xlsx...) numa pasta FORA do repositório e rodar:
       python mapeamento/gerar_inventario.py <pasta>
   O inventário passa a mostrar, para cada coluna do template, se ela é usada em produção,
   o valor dominante e se é constante — inclusive os campos AD_.
   ============================================================================= */

-- 1) Dicionário dos campos AD_ (customizados da Apli) de todas as tabelas de carga
SELECT C.*
FROM TDDCAM C
WHERE C.NOMETAB IN ('TGFPAR','TGFPRO','TCSCON','TCSPSC','TCSPRE','TCSOCC','TGFEST','TGFCUS','TGFMBC','TGFFIN','TCBLAN')
  AND C.NOMECAMPO LIKE 'AD\_%' ESCAPE '\'
ORDER BY C.NOMETAB, C.NOMECAMPO;

-- 2) Opções (listas de valores) desses campos AD_
SELECT C.NOMETAB, C.NOMECAMPO, O.*
FROM TDDOPC O
JOIN TDDCAM C ON C.NUCAMPO = O.NUCAMPO
WHERE C.NOMETAB IN ('TGFPAR','TGFPRO','TCSCON','TCSPSC','TCSPRE','TCSOCC','TGFEST','TGFCUS','TGFMBC','TGFFIN','TCBLAN')
  AND C.NOMECAMPO LIKE 'AD\_%' ESCAPE '\'
ORDER BY C.NOMETAB, C.NOMECAMPO;

-- 3) Tabelas completas (cadastros e contratos: todas as linhas)
SELECT * FROM TGFPAR;
SELECT * FROM TCSCON;
SELECT * FROM TCSPSC;
SELECT * FROM TCSPRE;
SELECT * FROM TCSOCC;
SELECT * FROM TGFEST;

-- 4) Tabelas de movimento: só o recorte recente basta para ver quais campos são usados
SELECT * FROM TGFCUS WHERE DTATUAL >= TO_DATE('01/10/2026','DD/MM/YYYY');
SELECT * FROM TGFMBC WHERE DTLANC  >= TO_DATE('01/10/2026','DD/MM/YYYY');
SELECT * FROM TGFFIN WHERE DTNEG   >= TO_DATE('01/10/2026','DD/MM/YYYY');   -- títulos: ainda sem template da Sankhya
SELECT * FROM TCBLAN WHERE DTMOV   >= TO_DATE('01/10/2026','DD/MM/YYYY');
