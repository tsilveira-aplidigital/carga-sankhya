"""Simula a geração das cargas a partir do banco: títulos a pagar/receber (TGFFIN provisório) e saldos bancários (TGFMBC).

Uso: python -m banco.simular [--corte AAAA-MM-DD]   (padrão: data da última extração)

Parceiros e produtos não são carregados: os cadastros de produção do Sankhya são a referência.
Preenche as tabelas do schema carga e gera em dados/saida/simulacao/AAAAMMDD/:
  - TGFFIN_receber.csv e TGFFIN_pagar.csv (só os títulos prontos), TGFMBC_saldos.csv
  - Simulacao_Carga_AAAAMMDD.xlsx: conciliação, exceções e o que ficou fora
"""
import argparse, csv
from datetime import date
from pathlib import Path

import psycopg
from openpyxl import Workbook
from openpyxl.styles import Font, PatternFill, Alignment
from openpyxl.utils import get_column_letter

from banco.carregar import ler_conexao, RAIZ
from banco.validar import validar

COLS_FIN = ["ad_idexterno", "codemp", "codparc", "recdesp", "numnota", "serienota", "desdobramento", "dtneg", "dtvenc",
            "vlrdesdob", "codmoeda", "vlrmoeda", "codnat", "codcencus", "codtiptit", "codctabcoint", "nossonum",
            "codbarra", "provisao", "historico"]
FONTE, CABEC = "Arial", PatternFill("solid", fgColor="1F3864")


def parametros():
    p = {}
    with open(RAIZ.parent / "mapeamento" / "parametros.csv", encoding="utf-8-sig") as f:
        for r in csv.DictReader(f, delimiter=";"):
            p[r["CHAVE"]] = r["VALOR"]
    return p


def exportar(cur, sql, cols, arq):
    cur.execute(sql)
    with open(arq, "w", encoding="utf-8", newline="\n") as f:
        w = csv.writer(f, delimiter=";", lineterminator="\n")
        w.writerow([c.upper() for c in cols])
        n = 0
        for r in cur:
            w.writerow(["" if v is None else v for v in r])
            n += 1
    return n


def aba(wb, titulo, cab, linhas, moeda=()):
    ws = wb.create_sheet(titulo)
    ws.append(cab)
    for c in ws[1]:
        c.font, c.fill = Font(name=FONTE, bold=True, color="FFFFFF"), CABEC
        c.alignment = Alignment(wrap_text=True, vertical="center")
    for l in linhas:
        ws.append(list(l))
    for row in ws.iter_rows(min_row=2):
        for c in row:
            c.font = Font(name=FONTE, size=10)
            if c.column in moeda:
                c.number_format = '#,##0.00;(#,##0.00);-'
    for i, h in enumerate(cab, 1):
        ws.column_dimensions[get_column_letter(i)].width = max(10, min(60, len(str(h)) + 4))
    ws.freeze_panes = "A2"
    ws.auto_filter.ref = ws.dimensions
    return ws


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--corte")
    a = ap.parse_args()
    p = parametros()
    with psycopg.connect(**ler_conexao()) as conn, conn.cursor() as cur:
        cur.execute("SELECT data_extracao FROM depara.v_ultima_extracao")
        corte = date.fromisoformat(a.corte) if a.corte else cur.fetchone()[0]
        for k, v in (("carga.corte", corte.isoformat()), ("carga.codlanc", p.get("TGFMBC_CODLANC", "")),
                     ("carga.codtipoper", p.get("TGFMBC_CODTIPOPER", "")), ("carga.origmov", p.get("TGFMBC_ORIGMOV", ""))):
            cur.execute("SELECT set_config(%s, %s, false)", (k, v))
        cur.execute((RAIZ / "simulacao.sql").read_text(encoding="utf-8"))
        conn.commit()

        saida = RAIZ.parent / "dados" / "saida" / "simulacao" / f"{corte:%Y%m%d}"
        saida.mkdir(parents=True, exist_ok=True)
        sel = "SELECT " + ", ".join(COLS_FIN) + " FROM carga.tgffin_provisorio WHERE _status = 'CARREGAR' AND _carteira = '{}' ORDER BY codemp, _vencimento"
        n_cr = exportar(cur, sel.format("CR"), COLS_FIN, saida / "TGFFIN_receber.csv")
        n_cp = exportar(cur, sel.format("CP"), COLS_FIN, saida / "TGFFIN_pagar.csv")
        cur.execute("SELECT * FROM carga.tgfmbc LIMIT 0")
        cols_mbc = [d.name for d in cur.description]
        n_mbc = exportar(cur, "SELECT * FROM carga.tgfmbc ORDER BY codctabcoint", cols_mbc, saida / "TGFMBC_saldos.csv")

        cur.execute("""
            SELECT _empresa, _carteira, count(*), sum(_valor),
                   count(*) FILTER (WHERE _status = 'CARREGAR'), sum(_valor) FILTER (WHERE _status = 'CARREGAR'),
                   count(*) FILTER (WHERE _status = 'EXCECAO'),  sum(_valor) FILTER (WHERE _status = 'EXCECAO'),
                   count(*) FILTER (WHERE _status = 'FORA'),     sum(_valor) FILTER (WHERE _status = 'FORA'),
                   count(*) FILTER (WHERE _valor IS NULL),       sum(_valor_moeda) FILTER (WHERE _valor IS NULL)
            FROM carga.tgffin_provisorio GROUP BY 1, 2 ORDER BY 1, 2 DESC""")
        resumo = cur.fetchall()
        cur.execute("""
            SELECT _empresa, _carteira, _status, coalesce(_motivo, '-'), count(*), sum(_valor)
            FROM carga.tgffin_provisorio WHERE _status <> 'CARREGAR' GROUP BY 1, 2, 3, 4 ORDER BY 3, 6 DESC NULLS LAST""")
        motivos = cur.fetchall()
        cur.execute("""
            SELECT _empresa, _carteira, ad_idexterno, _parceiro_totvs, _nome, _natureza_totvs, _tipo_totvs, _vencimento,
                   _valor, _valor_moeda, codemp, codparc, codnat, codtiptit, codctabcoint, _motivo
            FROM carga.tgffin_provisorio WHERE _status = 'EXCECAO' ORDER BY _valor DESC""")
        excecoes = cur.fetchall()
        cur.execute("""
            SELECT v.emp, v.banco, v.agencia, v.conta, v.nome, v.saldo_cadastro_totvs, m.codctabcoint,
                   concat_ws(' | ', CASE WHEN m.codctabcoint IS NULL THEN 'conta sem de-para no Sankhya' END,
                             CASE WHEN m.codlanc IS NULL OR m.codtipoper IS NULL OR m.origmov IS NULL
                                  THEN 'CODLANC/CODTIPOPER/ORIGMOV não definidos (Sankhya)' END,
                             'saldo do cadastro do TOTVS: substituir pelo extrato de 31/12')
            FROM depara.v_contas_bancarias v
            JOIN carga.tgfmbc m ON m.ad_idexterno = 'SALDO-' || v.emp || '-' || v.banco || '-' || v.agencia || '-' || v.conta
            ORDER BY 1, 6 DESC""")
        saldos = cur.fetchall()
        _, erros_mbc = validar(conn, "tgfmbc")

    wb = Workbook()
    ws = wb.active
    ws.title = "Leia-me"
    for t in [f"Simulação da carga · extração de {corte:%d/%m/%Y} · data de corte {corte:%d/%m/%Y}", "",
              "Parceiros e produtos não são carregados: o cadastro de produção do Sankhya é a referência.",
              "Natureza e tipo de título: decisão do Financeiro quando existe; senão, a sugestão da planilha de de-para.",
              "TGFFIN em layout PROVISÓRIO (template da Sankhya ainda não recebido).",
              "Saldos bancários com o saldo do cadastro do TOTVS: na virada, entram os extratos de 31/12.",
              "", f"Arquivos gerados: TGFFIN_receber.csv ({n_cr} títulos) · TGFFIN_pagar.csv ({n_cp}) · TGFMBC_saldos.csv ({n_mbc} contas)"]:
        ws.append([t])
    ws["A1"].font = Font(name=FONTE, bold=True, size=13)
    ws.column_dimensions["A"].width = 110
    aba(wb, "Conciliação", ["Empresa", "Carteira", "Qtd em aberto TOTVS", "Valor TOTVS (R$)", "Qtd carga", "Valor carga",
                            "Qtd exceção", "Valor exceção", "Qtd fora", "Valor fora",
                            "Qtd em moeda estrangeira sem taxa (fora dos valores em R$)", "Valor na moeda original"],
        resumo, moeda={4, 6, 8, 10, 12})
    aba(wb, "Motivos", ["Empresa", "Carteira", "Status", "Motivo", "Qtd", "Valor (R$)"], motivos, moeda={6})
    aba(wb, "Exceções", ["Empresa", "Carteira", "ID externo", "Parceiro TOTVS", "Nome", "Natureza TOTVS", "Tipo",
                         "Vencimento", "Valor (R$)", "Valor moeda original", "CODEMP", "CODPARC", "CODNAT", "CODTIPTIT",
                         "CODCTABCOINT", "Motivo"], excecoes, moeda={9, 10})
    aba(wb, "Saldos bancários", ["Empresa", "Banco", "Agência", "Conta", "Nome", "Saldo (cadastro TOTVS)",
                                 "CODCTABCOINT", "Pendências"], saldos, moeda={6})
    aba(wb, "Validação TGFMBC", ["ID externo", "Coluna", "Problema (regras do LEIA-ME do template)"], erros_mbc)
    rel = saida / f"Simulacao_Carga_{corte:%Y%m%d}.xlsx"
    wb.save(rel)
    print(f"Simulação com corte em {corte:%d/%m/%Y}")
    print(f"{'empresa':12} {'cart':4} {'aberto':>7} {'carga':>7} {'exceção':>8} {'fora':>7}")
    for r in resumo:
        print(f"{r[0]:12} {r[1]:4} {r[2]:>7} {r[4]:>7} {r[6]:>8} {r[8]:>7}")
    print(f"\nTGFMBC: {n_mbc} contas com saldo, {len(erros_mbc)} problemas de template (aba Validação TGFMBC)")
    print(f"Arquivos em {saida}")


if __name__ == "__main__":
    main()
