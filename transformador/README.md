# Transformador TOTVS → Sankhya

Lê os arquivos extraídos do Protheus pela DSF e gera os arquivos de carga no layout da Sankhya,
com **todas as colunas do template**, mais a conciliação e a lista do que precisa ser corrigido.
Roda no seu computador: os dados de clientes não saem da máquina.

## 1. Instalar (uma vez)

1. Instale o **Python 3.12** em <https://www.python.org/downloads/windows/> e marque
   **"Add python.exe to PATH"** na primeira tela do instalador.
2. Baixe o repositório `carga-sankhya` (GitHub › Code › Download ZIP, ou `git clone`).
3. Dê dois cliques em **`instalar.bat`**, na raiz do repositório.

## 2. Organizar as pastas (fora do repositório)

```
C:\carga\
  dsf\20261218\        arquivos que a DSF mandar, como vieram (CSV ou XLSX)
  sankhya\             exportações da produção do Sankhya (TGFPAR.xlsx ...), opcional
  saida\20261218\      onde o transformador grava o resultado
```

O transformador reconhece cada arquivo pelo nome físico da tabela no Protheus
(`SA1010`, `SE1020`...). Se a DSF mandar com outro nome, informe em
`mapeamento\arquivos.csv` (`arquivo;alias;empresa`, ex.: `clientes_apli.csv;SA1;01`).

## 3. Rodar

```
rodar.bat C:\carga\dsf\20261218 C:\carga\saida\20261218 2026-12-18 C:\carga\sankhya
```

Parâmetros: pasta da DSF, pasta de saída, **data de corte** (AAAA-MM-DD) e, opcional, a pasta
com as exportações do Sankhya. Sem `rodar.bat`: `python -m transformador --help`.

## 4. O que sai

| Pasta / arquivo | Conteúdo |
|---|---|
| `carga\` | Arquivos para importar no Sankhya, no layout do template, separador `;` |
| `relatorio_carga.xlsx` | Resumo, conciliação origem × carga, exceções, motivos e arquivos lidos |
| `de-para-pendente\` | Códigos do TOTVS que ainda não têm correspondência no Sankhya |
| `apoio\` | Todas as linhas, com as colunas de conferência (começam com `_`) |

## 5. O ciclo de trabalho

1. Rodar.
2. Abrir `relatorio_carga.xlsx`, aba **Motivos**: o que impediu linhas de entrar na carga.
3. Preencher os arquivos de `de-para-pendente\` (coluna do código Sankhya) e **colar as linhas**
   no arquivo de mesmo nome em `mapeamento\de-para\`.
4. Rodar de novo, até as exceções que sobrarem serem só as que o negócio decidiu tratar à mão.

Na virada é a mesma coisa: trocar a pasta da DSF e a data de corte.

## 6. Onde ficam as regras

| Arquivo | Quem mantém | Para quê |
|---|---|---|
| `mapeamento\de-para\empresas.csv` | Jefferson | Empresa/filial do TOTVS → CODEMP. FILIAL vazia vale para todas. |
| `mapeamento\de-para\naturezas.csv` | Jefferson / Lenivaldo | Natureza do TOTVS → CODNAT |
| `mapeamento\de-para\contas_bancarias.csv` | Jefferson | Banco/agência/conta → CODCTABCOINT |
| `mapeamento\de-para\tipos_titulo.csv` | Jefferson | Tipo de título (por carteira) → CODTIPTIT |
| `mapeamento\parametros.csv` | Tiago / Sankhya | Separador decimal e códigos do lançamento de saldo inicial |
| `mapeamento\defaults\<TABELA>.csv` | Tiago | Valores fixos por coluna (ex.: os 97 constantes da TGFPRO) |
| `transformador\sql\*.sql` | Tiago / Claude | A regra de cada carga, em SQL |

## 7. Regras já aplicadas

- **Parceiros:** um por CNPJ/CPF, juntando clientes e fornecedores das duas empresas. Quem já
  existe no Sankhya (pela exportação TGFPAR) vem com CODPARC, para atualizar em vez de duplicar.
- **Contas a receber:** só saldo em aberto. Ficam **fora da carga**, no arquivo de apoio:
  parcelas HaaS futuras (viram contrato), retenções de impostos e créditos de clientes (RA/NCC).
- **Contas a pagar:** só saldo em aberto. Adiantamentos (PA/NDF) ficam fora; moeda estrangeira
  vira exceção até a regra de conversão ser definida.
- **Saldo bancário:** último saldo do TOTVS até a data de corte, um lançamento por conta. Confira
  com o extrato antes de carregar.
- **Títulos (TGFFIN):** layout **provisório** até a Sankhya mandar o template. Quando chegar,
  salve em `templates-sankhya\financeiro\TGFFIN.csv` e aponte em `transformador\entidades.py`.

## 8. Testar sem dados reais

```
python tests\gerar_dados_teste.py C:\carga\teste\dsf
rodar.bat C:\carga\teste\dsf C:\carga\teste\saida 2026-12-18
```
