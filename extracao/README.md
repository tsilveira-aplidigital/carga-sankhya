# Extração do Protheus

Consultas T-SQL contra o Protheus restaurado (`CC5QDY_184667_PR_PD`, SQL Server).
Os campos foram conferidos na documentação da Red Rex (`ApliDigital/prm`, branch `homolog`,
pasta `docs/totvs`, dicionário gerado do dump de 27/10/2026).

| Script | Gera | Destino Sankhya | Situação |
|---|---|---|---|
| `00_cobertura_tabelas.sql` | contagem de linhas por tabela (só metadado) | — | pronto |
| `01_parceiros.sql` | um parceiro por CNPJ, de SA1 + SA2 das duas empresas | TGFPAR | pronto para ensaio |
| `02_titulos_receber_abertos.sql` | títulos com saldo, por categoria | TGFFIN | aguarda template da Sankhya |
| `03_base_contratos_haas.sql` | contratos HaaS reconstruídos das parcelas TRM futuras | TCSCON / TCSPSC / TCSPRE | conferir com as planilhas |
| `04_produtos.sql` | produtos ativos no padrão da TGFPRO de produção | TGFPRO (delta) | revisado com a extração de produção; falta a fonte do SKU |
| `05_titulos_pagar_abertos.sql` | títulos a pagar com saldo, por categoria (moeda, retenções, adiantamentos) | TGFFIN | campos padrão Protheus — conferir SE2 |
| `06_bancos_saldos.sql` | contas bancárias e último saldo até o corte | TGFMBC | campos padrão Protheus — conferir SA6/SE8 |
| `07_conferencia_financeiro.sql` | totais por empresa, tipo e aging (só agregados) | conferência | pronto |
| `sankhya_producao.sql` | dicionário dos campos AD_ + extrações de produção do Sankhya | todas | rodar no DbExplorer |
| `defaults_tgfpro.csv` | 97 campos com valor único em produção | TGFPRO | copiar na carga |

Ainda sem script (tabelas não documentadas pela Red Rex, mas presentes no dump):
SE2 (pagar), SA6/SE8 (bancos), SB2/SB9 (estoque e custo), CT1/CQ1/CTT (contábil).

## Regras

- Toda consulta filtra `D_E_L_E_T_ <> '*'` e aplica `RTRIM` em texto (convenções do Protheus).
- Empresa 01 = ApliDigital (tabelas `*010`), empresa 02 = Content (`*020`).
- `@CORTE`: `'20261027'` no ensaio com o dump atual; `'20261231'` na carga final.
- **Saída nunca vai para o git.** Exportar para `saida/` (ignorada) e conferir lá.
- Colunas que começam com `_` são de apoio à conferência: remover antes de importar.

## Atenção: HaaS da Content

As parcelas futuras de HaaS já existem como títulos (`TRM`) até 2029. Elas são a base dos
contratos (script 03) e por isso **não** entram na carga de títulos (script 02 marca como
`HAAS_PARCELA_FUTURA`). Carregar as duas coisas geraria cobrança em dobro no Sankhya.

## Regra: todas as colunas

Toda carga sai com **todas** as colunas do template "Todas as colunas", na ordem do template,
incluindo os campos AD_ criados para a Apli. O inventário campo a campo está em
`mapeamento/Inventario_Campos_Templates.xlsx` (gerado por `mapeamento/gerar_inventario.py`).
Uma coluna só pode ir vazia se estiver vazia em produção ou se o inventário disser por quê.
