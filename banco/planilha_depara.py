"""Gera a planilha de revisão dos de-paras para o Financeiro (uma aba por de-para).

Uso: python -m banco.planilha_depara [pasta_saida]   (padrão: dados/saida/depara)

As colunas amarelas são as que o Financeiro preenche; as listas suspensas trazem os cadastros do Sankhya.
A sugestão já vem copiada na coluna de decisão quando a confiança é Alta: basta conferir.
"""
import sys
from datetime import date
from pathlib import Path

import psycopg
from openpyxl import Workbook
from openpyxl.styles import Alignment, Font, PatternFill
from openpyxl.utils import get_column_letter
from openpyxl.worksheet.datavalidation import DataValidation

from banco.carregar import ler_conexao, RAIZ

AMARELO = PatternFill("solid", fgColor="FFF2CC")
CABEC = PatternFill("solid", fgColor="1F3864")
FONTE = "Arial"
EMPRESA = {"01": "Aplidigital", "02": "Content"}


def consulta(conn, q):
    with conn.cursor() as cur:
        cur.execute(q)
        return cur.fetchall()


def aba(wb, titulo, cabecalho, linhas, larguras, editaveis, formatos=None):
    ws = wb.create_sheet(titulo)
    ws.append(cabecalho)
    for c in ws[1]:
        c.font = Font(name=FONTE, bold=True, color="FFFFFF")
        c.fill = CABEC
        c.alignment = Alignment(wrap_text=True, vertical="center")
    ws.row_dimensions[1].height = 32
    for l in linhas:
        ws.append(list(l))
    for i, w in enumerate(larguras, 1):
        ws.column_dimensions[get_column_letter(i)].width = w
    for row in ws.iter_rows(min_row=2):
        for c in row:
            c.font = Font(name=FONTE, size=10)
            c.alignment = Alignment(vertical="top", wrap_text=c.column in (formatos or {}).get("quebra", ()))
            if c.column in editaveis:
                c.fill = AMARELO
            if c.column in (formatos or {}).get("moeda", ()):
                c.number_format = '#,##0.00;(#,##0.00);-'
    ws.freeze_panes = "A2"
    ws.auto_filter.ref = ws.dimensions
    return ws


def lista(wb, nome, valores):
    ws = wb[nome] if nome in wb.sheetnames else wb.create_sheet(nome)
    for i, v in enumerate(valores, 1):
        ws.cell(i, 1, v)
    ws.sheet_state = "hidden"
    return f"'{nome}'!$A$1:$A${max(len(valores), 1)}"


def validar(ws, faixa_lista, coluna, n):
    if n == 0:
        return
    dv = DataValidation(type="list", formula1=faixa_lista, allow_blank=True, showErrorMessage=False)
    ws.add_data_validation(dv)
    dv.add(f"{coluna}2:{coluna}{n + 1}")


def main():
    saida = Path(sys.argv[1]) if len(sys.argv) > 1 else RAIZ.parent / "dados" / "saida" / "depara"
    saida.mkdir(parents=True, exist_ok=True)
    with psycopg.connect(**ler_conexao()) as conn:
        data_ext = consulta(conn, "SELECT data_extracao FROM depara.v_ultima_extracao")[0][0]
        nat = consulta(conn, """
            SELECT emp, carteira, codigo_totvs, descricao_totvs, qtd, saldo,
                   codnat_sugerido || coalesce(' - ' || descricao_sugerida, ''), confianca, motivo,
                   coalesce(codnat_decidido || coalesce(' - ' || descricao_decidida, ''),
                            CASE WHEN confianca = 'Alta' AND descricao_sugerida IS NOT NULL
                                 THEN codnat_sugerido || ' - ' || descricao_sugerida END),
                   observacao
            FROM depara.v_naturezas ORDER BY emp, carteira, saldo DESC""")
        lista_nat = [f"{c} - {d}" for c, d in consulta(conn, """
            SELECT codnat, descrnat FROM sankhya.tgfnat WHERE analitica = 'S' AND coalesce(ativa, 'S') = 'S'
            ORDER BY codnat::bigint""")]
        tip = consulta(conn, """
            SELECT carteira, tipo_totvs, qtd_aplidigital, saldo_aplidigital, qtd_content, saldo_content,
                   codtiptit_sugerido || coalesce(' - ' || descricao_sugerida, ''), tratamento_sugerido, confianca, motivo,
                   coalesce(codtiptit_decidido::text, CASE WHEN confianca = 'Alta' THEN codtiptit_sugerido || coalesce(' - ' || descricao_sugerida, '') END),
                   tratamento_decidido, observacao
            FROM depara.v_tipos_titulo ORDER BY carteira DESC, coalesce(saldo_aplidigital, 0) + coalesce(saldo_content, 0) DESC""")
        lista_tit = [f"{c} - {d}" for c, d in consulta(conn, """
            SELECT codtiptit, descrtiptit FROM sankhya.tgftit WHERE coalesce(ativo, 'S') = 'S' AND codtiptit IS NOT NULL
            ORDER BY codtiptit::bigint""")]
        par = consulta(conn, """
            SELECT emp, papel, cod, loja, nome, cgc, uf, qtd, saldo, situacao, NULL, NULL
            FROM depara.v_parceiros WHERE situacao <> 'Encontrado' ORDER BY situacao, saldo DESC""")
        cta = consulta(conn, """
            SELECT emp, banco, agencia, conta, nome, saldo_cadastro_totvs, qtd_titulos_cr, saldo_titulos_cr,
                   contas_sankhya_encontradas,
                   coalesce(codctabcoint_decidido::text,
                            CASE WHEN contas_sankhya_encontradas NOT LIKE '%|%' THEN split_part(contas_sankhya_encontradas, ' ', 1) END),
                   observacao
            FROM depara.v_contas_bancarias WHERE ativa ORDER BY contas_sankhya_encontradas IS NULL DESC, emp, saldo_titulos_cr DESC, banco""")
        emp = consulta(conn, "SELECT emp, filial, descricao, codemp, nomefantasia, cgc FROM depara.v_empresas ORDER BY 1, 2")

    wb = Workbook()
    ws = wb.active
    ws.title = "Leia-me"
    texto = [
        f"Revisão dos de-paras TOTVS → Sankhya · extração DSF de {data_ext:%d/%m/%Y}",
        "",
        "Só aparecem os itens usados em títulos em aberto (a receber e a pagar), ordenados pelo saldo.",
        "Colunas AMARELAS: preencher. As demais são informação.",
        "Coluna 'Decisão': escolha na lista (cadastros de produção do Sankhya). Quando a sugestão tem confiança Alta,",
        "ela já vem copiada na decisão: confira e troque se discordar.",
        "Confiança Média ou Baixa: a decisão está vazia de propósito, leia o motivo antes de escolher.",
        "Não mude a ordem nem os nomes das colunas: a planilha volta para o banco do jeito que está.",
        "",
        "Abas: Naturezas · Tipos de título · Parceiros pendentes · Contas bancárias · Empresas",
    ]
    for t in texto:
        ws.append([t])
    ws["A1"].font = Font(name=FONTE, bold=True, size=13)
    for r in ws.iter_rows(min_row=2):
        r[0].font = Font(name=FONTE, size=10)
    ws.column_dimensions["A"].width = 120

    linhas_nat = [(EMPRESA[r[0]], *r[1:]) for r in nat]
    w = aba(wb, "Naturezas", ["Empresa", "Carteira", "Natureza TOTVS", "Descrição TOTVS", "Qtd títulos", "Saldo em aberto",
                              "Sugestão Sankhya", "Confiança", "Motivo", "Decisão (natureza Sankhya)", "Observação"],
            linhas_nat, [12, 9, 13, 32, 9, 16, 40, 10, 60, 45, 30], {10, 11}, {"moeda": {6}, "quebra": {9}})
    validar(w, lista(wb, "lista_naturezas", lista_nat), "J", len(linhas_nat))

    w = aba(wb, "Tipos de título", ["Carteira", "Tipo TOTVS", "Qtd Aplidigital", "Saldo Aplidigital", "Qtd Content", "Saldo Content",
                                    "Sugestão Sankhya", "Tratamento sugerido", "Confiança", "Motivo",
                                    "Decisão (tipo Sankhya)", "Tratamento decidido", "Observação"],
            tip, [9, 10, 10, 16, 10, 16, 30, 30, 10, 55, 32, 30, 30], {11, 12, 13}, {"moeda": {4, 6}, "quebra": {8, 10}})
    validar(w, lista(wb, "lista_tipos", lista_tit), "K", len(tip))
    validar(w, lista(wb, "lista_tratamento", ["Carregar", "Não carregar", "Carregar com ajuste"]), "L", len(tip))

    linhas_par = [(EMPRESA[r[0]], *r[1:]) for r in par]
    aba(wb, "Parceiros pendentes", ["Empresa", "Papel", "Código TOTVS", "Loja", "Nome", "CNPJ/CPF", "UF", "Qtd títulos",
                                    "Saldo em aberto", "Situação", "CODPARC Sankhya", "Observação"],
        linhas_par, [12, 11, 11, 6, 40, 17, 5, 9, 16, 42, 14, 30], {11, 12}, {"moeda": {9}})

    linhas_cta = [(EMPRESA[r[0]], *r[1:]) for r in cta]
    aba(wb, "Contas bancárias", ["Empresa", "Banco", "Agência", "Conta", "Nome no TOTVS", "Saldo no cadastro TOTVS",
                                 "Qtd títulos CR (portador)", "Saldo títulos CR", "Conta(s) do Sankhya encontradas",
                                 "Decisão (CODCTABCOINT)", "Observação"],
        linhas_cta, [12, 7, 9, 13, 30, 16, 12, 16, 40, 16, 30], {10, 11}, {"moeda": {6, 8}})

    linhas_emp = [(EMPRESA[r[0]], *r[1:]) for r in emp]
    aba(wb, "Empresas", ["Empresa TOTVS", "Filial TOTVS", "Descrição", "CODEMP Sankhya", "Nome no Sankhya", "CNPJ"],
        linhas_emp, [14, 10, 26, 14, 44, 18], set())

    arq = saida / f"Depara_Revisao_{data_ext:%Y%m%d}.xlsx"
    wb.save(arq)
    print(f"Planilha gerada: {arq}")
    print(f"  Naturezas: {len(nat)} · Tipos de título: {len(tip)} · Parceiros pendentes: {len(par)} · Contas: {len(cta)}")


if __name__ == "__main__":
    main()
