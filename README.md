# aplidigital-cutover-cargas

Cargas do cutover TOTVS Protheus → Sankhya OM (Projeto Compasso, virada 01/01/2027).
Repositório **separado do projeto do PRM**: aqui ficam só os templates de carga da Sankhya,
o mapeamento de origem e os scripts de extração/transformação.

## Estrutura

| Pasta | Conteúdo |
|---|---|
| `templates-sankhya/` | Templates do Importador de Dados recebidos da Sankhya em 15/12/2026 (somente cabeçalhos, sem dados) |
| `mapeamento/` | Matriz Templates Sankhya × origem no Protheus (`APLIDIGITAL_Matriz_Cargas_Sankhya_x_TOTVS.xlsx`) |
| `extracao/` | Scripts de extração do TOTVS (SQL/API), por tabela de destino |
| `docs/` | Plano do ensaio financeiro e planilha de conferência |
| `transformador/` | **Transformador TOTVS → Sankhya** (Python + DuckDB). Ver `transformador/README.md` |
| `saida/` | CSVs gerados para importação — **não versionados** (contêm dados de clientes) |

## Regras dos templates (leia-me da Sankhya)

- Preencher sempre o template **"Todas as colunas"**; o "Colunas obrigatórias" é só referência.
- CSV separado por `;`.
- `AD_IDEXTERNO` = chave do legado (TOTVS). Exige o campo e o índice criados em cada tabela no Sankhya.
- Colunas `ID_EXTERNO_<campo>` apontam para o `AD_IDEXTERNO` de outra tabela. Para usar o código do
  Sankhya, remover a coluna `ID_EXTERNO_<campo>` e incluir `<campo>` com o código Sankhya.
- Parceiros podem usar o Busca CEP: cidade, bairro e endereço deixam de ser essenciais.

## Ordem de carga

1. TGFPAR (parceiros, delta)  2. TGFPRO (produtos, delta)  3. TCSCON → TCSPSC → TCSPRE (contratos)
4. TGFEST (estoque)  5. TGFCUS (custos)  6. TGFFIN (títulos — **template ainda não recebido**)
7. TGFMBC (saldo bancário de abertura)  8. TCBLAN (balancete de abertura)

## Como rodar o transformador (Windows)

1. `instalar.bat` (uma vez)
2. `rodar.bat <pasta DSF> <pasta saída> <data de corte AAAA-MM-DD> [pasta exportações Sankhya]`

Detalhes em `transformador/README.md`.

## Pendências

- [ ] Template de títulos a receber/pagar (TGFFIN) — pedir à Sankhya
- [x] Mapeamento da Red Rex lido (`ApliDigital/prm` › `docs/totvs`, homolog) — ver `mapeamento/` e `extracao/`
- [ ] Quem executa as consultas: Red Rex (tem o dump de 27/10) ou TI Apli com novo backup
- [ ] Posição de 31/12: novo backup do TOTVS Cloud ou relatórios exportados pelo Financeiro
- [ ] Decidir: parcelas HaaS (TRM) futuras viram contrato, não título (evitar cobrança em dobro)
- [ ] Reforma tributária: GRUPOIBSCBS/CODCLASTRIBNAC vazios nos 4.022 produtos de produção (ver mapeamento/Perfil_TGFPRO_Producao.xlsx)
- [ ] Regra do sufixo -S no AD_IDEXTERNO de serviços e fonte do SKU completo no TOTVS
- [ ] Documentar SE2, SA6, SE8, SB2, SB9, CT1, CQ1, CTT (gerador da Red Rex) e escrever os scripts

## Banco de dados (PostgreSQL)

As extrações da DSF são carregadas num PostgreSQL local (banco `carga-sankhya`) para consulta em SQL.

1. Uma vez: rode `instalar.bat` de novo (instala o driver `psycopg`) e copie `banco\conexao_exemplo.txt`
   para `banco\conexao.env`, ajustando usuário e senha. O `conexao.env` não vai para o git.
2. A cada extração: `carregar.bat dados\dsf\20261218`

Schemas: `bruto` (uma tabela por arquivo da DSF: `bruto.sa1`, `bruto.se1`…, com `emp` e `data_extracao`
na frente de todas as colunas, em texto e sem espaços à direita), `depara`, `carga` e `controle`
(`controle.carga_arquivo` registra cada arquivo carregado). Recarregar a mesma pasta substitui só aquela data.

### Cadastros do Sankhya e revisão dos de-paras

1. Rode as consultas de `extracao\sankhya_referencias.sql` no Sankhya e salve as exportações em `dados\sankhya\`
   (qualquer nome: a tabela é reconhecida pelas colunas).
2. `carregar_sankhya.bat` carrega no schema `sankhya` e cruza com o TOTVS (visões `depara.v_*`).
3. `gerar_planilha.bat` gera `dados\saida\depara\Depara_Revisao_AAAAMMDD.xlsx` para o Financeiro.

As sugestões de natureza e de tipo de título ficam em `mapeamento\de-para\*_sugestao.csv`.
Requer `pip install xlrd` para ler o .xls exportado pelo Sankhya.

### Simulação das cargas

Parceiros e produtos **não** são carregados: os cadastros de produção do Sankhya são a referência (decisão do
Financeiro em 18/12). Títulos e saldos usam o CODPARC do Sankhya, encontrado pelo CNPJ/CPF.

`simular.bat [AAAA-MM-DD]` preenche `carga.tgffin_provisorio` e `carga.tgfmbc` e gera em
`dados\saida\simulacao\AAAAMMDD\` os arquivos de carga e a planilha de conciliação/exceções.
