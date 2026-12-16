# Plano de extração e ensaio — Bancos, Contas a Pagar e Contas a Receber

Projeto Compasso · Virada TOTVS → Sankhya OM · Versão 1 · 16/12/2026
Escopo: as três cargas que decidem o caixa de janeiro. Cadastro de produtos segue pela
base higienizada em planilha (fora deste plano); parceiros entram como pré-requisito.

## 1. O problema que o ensaio precisa resolver

No dia 04/01 a posição de contas a pagar, contas a receber e saldos bancários tem que sair do
TOTVS **ao vivo**, virar o template da Sankhya e estar carregada e conferida no dia 05/01.
Hoje existem dois caminhos de extração, e nenhum foi testado:

| Rota | Como funciona | Serve para 04/01? |
|---|---|---|
| **A — Dump (Red Rex)** | Consultas SQL (`extracao/02`, `05`, `06`) no backup do Protheus de 27/10 | Não sozinha: o dump é de 27/10 e um backup novo do TOTVS Cloud não chega a tempo |
| **B — Exportação pelo Financeiro** | Relatórios / exportação das telas do Protheus feitos pelos próprios usuários | **Sim**: não depende do parceiro TOTVS nem de backup |

**Estratégia:** a rota B é a da virada. A rota A serve para provar que a rota B não perde
nada: os dois caminhos, na mesma data (27/10), têm que dar exatamente os mesmos títulos e
saldos. Depois, um segundo ensaio repete a rota B com dados reais e cronômetro, como no dia 04/01.

## 2. Pré-requisitos (até sexta, 18/12)

| # | Item | Dono | Por que bloqueia |
|---|---|---|---|
| P1 | **Template de títulos (TGFFIN)** enviado pela Sankhya | Tiago → Sankhya | Sem ele não há CSV de contas a pagar e a receber |
| P2 | Base de **teste** do Sankhya atualizada com cópia da produção | Sankhya | O ensaio carrega no teste; parceiros precisam existir lá |
| P3 | Rodar `00_cobertura_tabelas.sql` e documentar SE2, SA6, SE8 | Red Rex | Scripts 05 e 06 usam o dicionário padrão, ainda não conferido |
| P4 | De-paras preenchidos: empresa/filial → CODEMP · conta (SA6) → CODCTABCOINT · natureza (SED) → CODNAT · tipo de título → tipo Sankhya | Jefferson + Sankhya | Sem de-para o importador rejeita a linha |
| P5 | Decisões de regra (seção 5) | Gustavo + Jefferson | Mudam o que entra na carga |
| P6 | Quem executa as consultas no dump e em que condições (prazo/custo) | Tiago + Red Rex | Fora do escopo do PRM |

## 3. Ensaio 1 — "o caminho funciona?" (21 a 23/12, posição 27/10)

| Dia | Atividade | Dono | Saída |
|---|---|---|---|
| **Seg 21/12** | Rota A: rodar `02`, `05`, `06` e `07` no dump com `@CORTE = '20261027'` | Red Rex | CSVs em `saida/` (fora do git) + totais do script 07 |
| Seg 21/12 | Rota B: exportar do Protheus, **com data-base 27/10**, títulos a receber, títulos a pagar e saldos bancários, com os campos da seção 6 | Jefferson / Ana Caroline | Planilhas de exportação |
| Seg 21/12 | Validar se a exportação traz nosso número, natureza, portador e moeda; se não trouxer, ajustar o relatório ou a tela | Jefferson | Roteiro de exportação definido |
| **Ter 22/12** | Conferir rota A × rota B por empresa, tipo e título (`Conferencia_Ensaio_Financeiro.xlsx`) | Tiago + Jefferson | Diferença zero, ou cada diferença explicada |
| Ter 22/12 | Transformar a rota B para o template TGFFIN/TGFMBC; aplicar de-paras e regras da seção 5 | Tiago | CSVs no layout da Sankhya |
| Ter 22/12 | Carga na base de **teste** | Sankhya | Log de importação (aceitas / rejeitadas) |
| **Qua 23/12** | Conferência pós-carga: totais por empresa, por parceiro (top 20) e aging iguais aos da origem | Jefferson / Ana Caroline | Planilha de conferência assinada |
| Qua 23/12 | Teste de baixa: um título migrado baixado pelo retorno CNAB (nosso número preservado) e um baixado manualmente | Jefferson | Evidência do teste |
| Qua 23/12 | Teste de pagamento de um título a pagar migrado (inclusive em moeda estrangeira, se houver) | Ana Caroline | Evidência do teste |
| Qua 23/12 | **Gate do ensaio 1**: caminho aprovado, ajustes listados | Tiago + Gustavo | Ata curta |

## 4. Ensaio 2 — "o dia 04/01 cabe no tempo?" (28 a 30/12, posição real)

Repete **exatamente** o roteiro de 04/01 com dados ao vivo, cronometrando cada passo.

| Dia | Atividade | Dono |
|---|---|---|
| **Seg 28/12** | Rota B com data-base 28/12, no horário previsto para 04/01; registrar a duração de cada passo | Jefferson / Ana Caroline |
| Seg 28/12 | Transformação + carga na base de teste + conferência | Tiago + Sankhya |
| **Ter 29/12** | Conciliar saldo do TOTVS × extrato do banco em 28/12; listar pendências de conciliação | Jefferson |
| Ter 29/12 | Medir o tempo total: precisa caber entre 04/01 à tarde e 05/01 às 12h | Tiago |
| **Qua 30/12** | Roteiro final do dia 04/01 (passo a passo, horários e responsáveis) e limpeza da base de teste | Tiago + Sankhya |

## 5. Decisões de regra antes do ensaio 1

| # | Pergunta | Recomendação |
|---|---|---|
| R1 | Parcelas futuras de HaaS (prefixo TRM, Content) entram como título? | **Não.** Viram contrato; só vencidas até o corte entram como título. Evita cobrança em dobro. |
| R2 | Retenções (PIS/COF/CSL/IRF) do contas a receber: carregar à parte ou abatidas do título? | Carregar o título pelo saldo **líquido** e registrar as retenções à parte (validar com o Fiscal). |
| R3 | Adiantamentos (RA de cliente, PA a fornecedor) | Carregar como crédito em aberto do parceiro, separados dos títulos normais. |
| R4 | Títulos a pagar em moeda estrangeira | Carregar na moeda original com a taxa do corte, ou convertidos em reais (decisão do Financeiro). |
| R5 | Saldo bancário de abertura | Saldo do **extrato** na data de corte; diferenças do TOTVS viram lista de pendências. |
| R6 | Data de corte única | Títulos e bancos na **mesma** posição; nada é baixado no TOTVS depois da extração. |

## 6. Campos mínimos da exportação (rota B)

- **Receber**: empresa/filial, prefixo, número, parcela, tipo, cliente+loja, CNPJ, emissão,
  vencimento real, valor, saldo, acréscimo/decréscimo, natureza, portador, agência, conta,
  **nosso número**, situação de cobrança, moeda.
- **Pagar**: empresa/filial, prefixo, número, parcela, tipo, fornecedor+loja, CNPJ, emissão,
  vencimento real, valor, saldo, natureza, moeda, taxa, código de barras.
- **Bancos**: empresa, banco, agência, conta, saldo do TOTVS na data, saldo do extrato.

## 7. Critérios de aprovação

1. Quantidade de títulos e soma de saldos **iguais** entre origem, CSV e Sankhya, por empresa e por tipo (tolerância R$ 0,00).
2. 100% dos títulos com parceiro encontrado no Sankhya pelo CNPJ.
3. 100% com natureza, conta bancária e tipo de título com de-para.
4. 100% dos títulos que tinham nosso número no TOTVS com o mesmo nosso número no Sankhya.
5. Saldo bancário de abertura = extrato, conta a conta.
6. Baixa por retorno CNAB de um título migrado funcionando.
7. Ensaio 2 cabendo na janela de 04/01 à tarde a 05/01 às 12h.
