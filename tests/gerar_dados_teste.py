"""Gera arquivos FICTÍCIOS no formato de extração do Protheus para testar o transformador.

Uso: python tests/gerar_dados_teste.py <pasta>
Nenhum dado real: nomes, CNPJs e valores são inventados.
Cobre os casos difíceis: latin-1, separador vírgula, decimal com vírgula, registros excluídos,
parcelas HaaS futuras, moeda estrangeira, cliente sem cadastro, adiantamentos e retenções.
"""
import csv
import random
import sys
from pathlib import Path

random.seed(42)
pasta = Path(sys.argv[1] if len(sys.argv) > 1 else "tests/dados_ficticios")
pasta.mkdir(parents=True, exist_ok=True)


def cnpj(i):
    return f"{11222333 + i:08d}0001{(i * 7) % 90 + 10:02d}"


def gravar(nome, cab, linhas, sep=";", enc="utf-8"):
    with open(pasta / nome, "w", newline="", encoding=enc) as f:
        w = csv.writer(f, delimiter=sep, quotechar='"', quoting=csv.QUOTE_MINIMAL)
        w.writerow(cab)
        w.writerows(linhas)


# Clientes (empresa 01 em latin-1; empresa 02 em utf-8 com separador vírgula)
cab_a1 = ["A1_FILIAL", "A1_COD", "A1_LOJA", "A1_NOME", "A1_NREDUZ", "A1_PESSOA", "A1_CGC", "A1_INSCR", "A1_INSCRM", "A1_END",
          "A1_COMPLEM", "A1_BAIRRO", "A1_COD_MUN", "A1_MUN", "A1_EST", "A1_CEP", "A1_DDD", "A1_TEL", "A1_EMAIL", "A1_MSBLQL", "D_E_L_E_T_"]
a1 = []
for i in range(1, 41):
    a1.append(["  ", f"{i:06d}", "01", f"REVENDA FICTÍCIA {i:03d} LTDA      ", f"REVENDA {i:03d}", "J", cnpj(i), "ISENTO", "",
               f"RUA DAS FLORES, {100 + i}", "", "CENTRO", "05208", "BARUERI", "SP", "06454000", "11", f"4000{i:04d}",
               f"financeiro{i}@exemplo.com.br", "1" if i % 13 == 0 else "2", "*" if i == 40 else ""])
gravar("SA1010.csv", cab_a1, a1, enc="latin-1")
a1_02 = [r[:] for r in a1[:15]]
for r in a1_02:
    r[3] = r[3].replace("REVENDA", "CLIENTE")
a1_02.append(["  ", "000099", "01", "CLIENTE SÓ DA CONTENT SA", "CLIENTE 99", "J", cnpj(99), "123456789", "", "AV PAULISTA 1000", "",
              "BELA VISTA", "50308", "SAO PAULO", "SP", "01310100", "11", "30000000", "x@exemplo.com.br", "2", ""])
gravar("SA1020_18122026.csv", cab_a1, a1_02, sep=",")

# Fornecedores (inclui estrangeiro e um que também é cliente)
cab_a2 = ["A2_FILIAL", "A2_COD", "A2_LOJA", "A2_NOME", "A2_NREDUZ", "A2_TIPO", "A2_CGC", "A2_INSCR", "A2_INSCRM", "A2_END",
          "A2_COMPLEM", "A2_BAIRRO", "A2_COD_MUN", "A2_MUN", "A2_EST", "A2_CEP", "A2_DDD", "A2_TEL", "A2_EMAIL", "A2_MSBLQL", "D_E_L_E_T_"]
a2 = [["  ", "F00001", "01", "FABRICANTE FICTICIO INC", "FABRICANTE A", "X", "", "", "", "1 MAIN ST", "", "", "", "SUNNYVALE", "EX", "", "", "", "ap@fab.example", "2", ""],
      ["  ", "F00002", "01", "DISTRIBUIDORA FICTICIA LTDA", "DISTRIB B", "J", cnpj(500), "111222333", "", "RUA B, 20", "", "CENTRO", "05208", "BARUERI", "SP", "06454000", "11", "4111", "b@ex.com", "2", ""],
      ["  ", "F00003", "01", "REVENDA FICTÍCIA 005 LTDA", "REVENDA 005", "J", cnpj(5), "ISENTO", "", "RUA DAS FLORES, 105", "", "CENTRO", "05208", "BARUERI", "SP", "06454000", "11", "40000005", "f5@ex.com", "2", ""]]
gravar("SA2010.csv", cab_a2, a2)

# Naturezas
gravar("SED010.csv", ["ED_FILIAL", "ED_CODIGO", "ED_DESCRIC", "D_E_L_E_T_"],
       [["  ", "1.01.001", "RECEITA REVENDA", ""], ["  ", "1.01.002", "RECEITA LOCACAO HAAS", ""], ["  ", "2.01.001", "FORNECEDORES IMPORTACAO", ""], ["  ", "2.02.001", "IMPOSTOS", ""]])

# Contas a receber (empresa 01 com decimal ponto; empresa 02 com decimal vírgula e HaaS TRM)
cab_e1 = ["E1_FILIAL", "E1_PREFIXO", "E1_NUM", "E1_PARCELA", "E1_TIPO", "E1_CLIENTE", "E1_LOJA", "E1_EMISSAO", "E1_VENCREA",
          "E1_VALOR", "E1_SALDO", "E1_SDACRES", "E1_SDDECRE", "E1_NATUREZ", "E1_PORTADO", "E1_AGEDEP", "E1_CONTA", "E1_NUMBCO",
          "E1_SITUACA", "E1_MOEDA", "E1_HIST", "E1_PNUMBER", "E1_SNUMBER", "E1_XREVFIN", "D_E_L_E_T_"]
e1 = []
for i in range(1, 61):
    cli = (i % 30) + 1
    v = round(random.uniform(500, 50000), 2)
    saldo = v if i % 5 else 0
    e1.append(["01", "1  ", f"{i:09d}", "A", "NF ", f"{cli:06d}", "01", "20261105", f"202612{(i % 28) + 1:02d}", f"{v:.2f}", f"{saldo:.2f}",
               "0", "0", "1.01.001", "341", "1234 ", "56789-0   ", f"{900000 + i}", "1", "1", f"VENDA NF {i}", "", "", "", ""])
e1.append(["01", "1  ", "000000999", " ", "RA ", "000003", "01", "20261201", "20261201", "1000.00", "1000.00", "0", "0", "1.01.001", "", "", "", "", "0", "1", "ADIANTAMENTO", "", "", "", ""])
e1.append(["01", "1  ", "000000010", "A", "PIS", "000011", "01", "20261105", "20261211", "65.00", "65.00", "0", "0", "1.01.001", "", "", "", "", "0", "1", "PIS RETIDO", "", "", "", ""])
e1.append(["01", "1  ", "000000777", "A", "NF ", "777777", "01", "20261105", "20261220", "1500.00", "1500.00", "0", "0", "1.01.001", "", "", "", "", "0", "1", "CLIENTE SEM CADASTRO", "", "", "", ""])
e1.append(["01", "1  ", "000000888", "A", "NF ", "000002", "01", "20261105", "20261220", "2500.00", "2500.00", "0", "0", "9.99.999", "", "", "", "", "0", "1", "NATUREZA NOVA", "", "", "", "*"])
gravar("SE1010.csv", cab_e1, e1)
e1_02 = []
for c in range(1, 6):
    for m in range(1, 13):
        mes = 202611 + m if m <= 2 else 202700 + (m - 2)
        venc = f"{mes}10" if m > 2 else ("20261110" if m == 1 else "20261210")
        e1_02.append(["01", "TRM", f"{c:06d}{m:03d}", "1", "FT ", f"{c:06d}", "01", "20261020", venc, "1234,56", "1234,56", "0", "0",
                      "1.01.002", "237", "0001", "12345", "" if m > 2 else f"77{c}{m}", "0", "1", f"LOCACAO TERMO {c}", f"FBX-T{c}0", f"SN{c:04d}AB", f"REVFIN{c}", ""])
gravar("SE1020.csv", cab_e1, e1_02)

# Contas a pagar (moeda estrangeira, PA, imposto)
cab_e2 = ["E2_FILIAL", "E2_PREFIXO", "E2_NUM", "E2_PARCELA", "E2_TIPO", "E2_FORNECE", "E2_LOJA", "E2_EMISSAO", "E2_VENCREA", "E2_VALOR",
          "E2_SALDO", "E2_NATUREZ", "E2_MOEDA", "E2_TXMOEDA", "E2_CODBAR", "E2_HIST", "D_E_L_E_T_"]
e2 = [["01", "INV", "000001", " ", "NF ", "F00001", "01", "20261101", "20261230", "12000.00", "12000.00", "2.01.001", "2", "5.42", "", "INVOICE FAB A", ""],
      ["01", "NF ", "000045", "1", "NF ", "F00002", "01", "20261110", "20261228", "8500.00", "8500.00", "2.01.001", "1", "0", "34191790010104351004791020150008291070026000", "COMPRA DISTRIB", ""],
      ["01", "NF ", "000046", "1", "NF ", "F00003", "01", "20261110", "20261229", "3200.00", "1600.00", "2.01.001", "1", "0", "", "PARCIAL", ""],
      ["01", "PA ", "000001", " ", "PA ", "F00002", "01", "20261201", "20261201", "5000.00", "5000.00", "2.01.001", "1", "0", "", "ADIANT FORNEC", ""],
      ["01", "TX ", "000010", " ", "TX ", "UNIAO ", "00", "20261201", "20270120", "980.00", "980.00", "2.02.001", "1", "0", "", "PIS COFINS CSLL", ""]]
gravar("SE2010.csv", cab_e2, e2)

# Bancos e saldos
gravar("SA6010.csv", ["A6_FILIAL", "A6_COD", "A6_AGENCIA", "A6_NUMCON", "A6_NOME", "A6_BLOCKED", "D_E_L_E_T_"],
       [["01", "341", "1234 ", "56789-0   ", "ITAU CC", "2", ""], ["01", "237", "0001 ", "12345     ", "BRADESCO CC", "2", ""], ["01", "001", "3333 ", "99999-9   ", "BB ANTIGA", "1", ""]])
gravar("SE8010.csv", ["E8_FILIAL", "E8_BANCO", "E8_AGENCIA", "E8_CONTA", "E8_DTSALAT", "E8_SALATUA", "D_E_L_E_T_"],
       [["01", "341", "1234 ", "56789-0   ", "20261217", "150000.25", ""], ["01", "341", "1234 ", "56789-0   ", "20261218", "152340.10", ""],
        ["01", "341", "1234 ", "56789-0   ", "20261219", "999999.99", ""], ["01", "237", "0001 ", "12345     ", "20261218", "-1250.00", ""]])

# Um arquivo que não segue o padrão de nome (deve aparecer como ignorado)
(pasta / "leia-me da DSF.txt").write_text("arquivo de exemplo sem padrão", encoding="utf-8")
print(f"Dados fictícios gerados em {pasta}")
