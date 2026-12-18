# Extração DSF — 18/12/2026 (primeira extração, para revisão de 21/12)

Recebida da DSF; arquivos mantidos como vieram (UTF-8 com BOM, separador vírgula, aspas, CRLF).
Excluídos (D_E_L_E_T_='*') já vêm filtrados. O SX3 (08) foi compactado em .gz porque passa de 350 MB,
acima do limite de 100 MB por arquivo do GitHub.

| Arquivo | Tabela | Aplidigital (010) | Content (020) |
|---|---|---|---|
| 01 Cadastro de clientes | SA1 | 3.096 | 362 |
| 02 Cadastro de fornecedor | SA2 | 1.339 | 273 |
| 03 Naturezas | SED | 321 | 237 |
| 04 Cadastro de bancos | SA6 | 29 | 16 |
| 05 Parâmetros bancários | SEE | 18 | 20 |
| 06 Cadastro de produtos | SB1 | 25.753 | 468 |
| 07 Complemento de produtos | SB5 | 25.751 | 2.107 |
| 08 Índices (SX3) | SX3 | .gz | .gz |
| 09 Títulos a receber | SE1 | 637 | 26.593 |
| 10 Títulos a pagar | SE2 | 1.011 | 227 |
| 11 Pedido de compras | SC7 | 158 | 229 |
| 12 Pedidos de vendas | SC5 | 93 | 51 |
| 13 Estoque saldo | SB2 | 564 | 144 |

Observação: "11 - Pedido de compras Aplidigital.csv" contém 109 caracteres NUL (0x00); a leitura precisa removê-los.
