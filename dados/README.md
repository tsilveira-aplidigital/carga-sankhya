# dados/

Arquivos reais usados e gerados pelo transformador. **Contém dados de clientes e fornecedores:**
o repositório é privado e o acesso deve ficar restrito a quem trabalha na carga.

| Pasta | Conteúdo |
|---|---|
| `dsf/AAAAMMDD/` | Extração do Protheus enviada pela DSF, como veio, uma pasta por data de extração |
| `sankhya/` | Exportações da produção do Sankhya (TGFPAR, naturezas, contas, empresas, tipos de título) |
| `saida/AAAAMMDD/` | Resultado de cada rodada do transformador (carga, apoio, de-para pendente, relatório) |

Exemplo de rodada:

    rodar.bat dados\dsf\20261218 dados\saida\20261218 2026-12-18 dados\sankhya
