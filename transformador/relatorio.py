"""Relatório da rodada em Excel: resumo, conciliação, exceções e avisos."""
from __future__ import annotations

import datetime as dt
from pathlib import Path

import pandas as pd
from openpyxl import Workbook
from openpyxl.styles import Alignment, Border, Font, PatternFill, Side

F = "Arial"
AZUL = "2C3B73"
fino = Side(style="thin", color="BFBFBF")
BORDA = Border(left=fino, right=fino, top=fino, bottom=fino)


def _tabela(ws, linha: int, df: pd.DataFrame, larguras: dict | None = None, formatos: dict | None = None) -> int:
    for j, c in enumerate(df.columns, 1):
        x = ws.cell(linha, j, str(c))
        x.font = Font(name=F, bold=True, color="FFFFFF", size=10)
        x.fill = PatternFill("solid", fgColor=AZUL)
        x.alignment = Alignment(wrap_text=True, vertical="center")
        x.border = BORDA
    for i, r in enumerate(df.itertuples(index=False), linha + 1):
        for j, v in enumerate(r, 1):
            x = ws.cell(i, j, None if (isinstance(v, float) and pd.isna(v)) else v)
            x.font = Font(name=F, size=10)
            x.border = BORDA
            if formatos and df.columns[j - 1] in formatos:
                x.number_format = formatos[df.columns[j - 1]]
    for j, c in enumerate(df.columns, 1):
        ws.column_dimensions[ws.cell(linha, j).column_letter].width = (larguras or {}).get(c, max(12, min(50, len(str(c)) + 4)))
    ws.freeze_panes = ws.cell(linha + 1, 1)
    return linha + len(df) + 2


def _titulo(ws, texto: str, sub: str) -> None:
    ws["A1"] = texto
    ws["A1"].font = Font(name=F, bold=True, size=14, color=AZUL)
    ws["A2"] = sub
    ws["A2"].font = Font(name=F, italic=True, size=9, color="595959")


def gravar_relatorio(arq: Path, args, corte, inventario, faltas, resultados, pendentes, params) -> Path:
    wb = Workbook()
    moeda = '#,##0.00;(#,##0.00);"-"'

    ws = wb.active
    ws.title = "Resumo"
    _titulo(ws, "RODADA DO TRANSFORMADOR TOTVS → SANKHYA",
            f"Corte {corte.strftime('%d/%m/%Y')} · executado em {dt.datetime.now():%d/%m/%Y %H:%M} · entrada {args.entrada}")
    resumo = pd.DataFrame([{
        "Carga": r["entidade"]["titulo"], "Arquivo gerado": r["entidade"]["arquivo_saida"],
        "Registros na origem": r["total"], "Na carga": r["carga"], "Com exceção": r["excecoes"], "Fora da carga": r["fora"],
        "Valor na origem (R$)": r["valor_total"], "Valor na carga (R$)": r["valor_carga"],
        "Layout": "PROVISÓRIO (sem template da Sankhya)" if r["provisorio"] else "Template Sankhya",
    } for r in resultados])
    lin = _tabela(ws, 4, resumo, {"Carga": 34, "Arquivo gerado": 30, "Layout": 34},
                  {"Valor na origem (R$)": moeda, "Valor na carga (R$)": moeda})
    avisos = []
    for r in resultados:
        n = r["entidade"]["titulo"]
        if r["provisorio"]:
            avisos.append((n, "Layout provisório: a Sankhya ainda não enviou o template de títulos (TGFFIN)."))
        if r["fora_do_template"]:
            avisos.append((n, "Colunas geradas que NÃO existem no template (não vão para a carga): " + ", ".join(r["fora_do_template"])))
        if r["obrig_vazias"]:
            avisos.append((n, "Colunas obrigatórias do template vazias em todas as linhas: " + ", ".join(sorted(r["obrig_vazias"]))))
    for k, v in pendentes.items():
        if v:
            avisos.append(("De-para", f"{v} código(s) de {k} sem de-para: ver pasta de-para-pendente"))
    if not params.get("TGFMBC_CODLANC"):
        avisos.append(("Saldo bancário", "Parâmetros do lançamento de saldo inicial (CODLANC, CODTIPOPER, ORIGMOV) não informados em mapeamento/parametros.csv."))
    if avisos:
        ws.cell(lin, 1, "Avisos").font = Font(name=F, bold=True, size=12, color=AZUL)
        _tabela(ws, lin + 1, pd.DataFrame(avisos, columns=["Onde", "Aviso"]), {"Onde": 34, "Aviso": 120})

    ws = wb.create_sheet("Conciliação")
    _titulo(ws, "CONCILIAÇÃO ORIGEM × CARGA", "Quantidade e valor por empresa, categoria e destino. CARGA + EXCEÇÃO + FORA DA CARGA = origem.")
    conc = pd.concat([r["conciliacao"] for r in resultados], ignore_index=True) if resultados else pd.DataFrame()
    if len(conc):
        conc.columns = ["Carga", "Empresa TOTVS", "Categoria", "Destino", "Qtd", "Valor (R$)"]
        _tabela(ws, 4, conc, {"Carga": 34, "Categoria": 26, "Destino": 16}, {"Valor (R$)": moeda})

    ws = wb.create_sheet("Exceções")
    _titulo(ws, "EXCEÇÕES — LINHAS QUE NÃO ENTRARAM NA CARGA", "Corrigir na origem ou no de-para e rodar de novo. A lista completa está na pasta apoio.")
    exc = []
    for r in resultados:
        d = r["excecoes_df"]
        if len(d):
            exc.append(pd.DataFrame({"Carga": r["entidade"]["titulo"], "Chave (AD_IDEXTERNO)": d["AD_IDEXTERNO"],
                                     "Empresa": d["_EMPRESA"], "Categoria": d["_CATEGORIA"], "Valor (R$)": d["_VALOR"],
                                     "Motivo": d["_EXCECAO"]}))
    if exc:
        exc_df = pd.concat(exc, ignore_index=True)
        _tabela(ws, 4, exc_df.head(20000), {"Carga": 30, "Chave (AD_IDEXTERNO)": 36, "Categoria": 24, "Motivo": 80}, {"Valor (R$)": moeda})
        ws2 = wb.create_sheet("Motivos")
        _titulo(ws2, "EXCEÇÕES AGRUPADAS POR MOTIVO", "Para priorizar o que corrigir primeiro.")
        mot = (exc_df.assign(Motivo=exc_df["Motivo"].str.split(r" \| ")).explode("Motivo")
               .groupby(["Carga", "Motivo"]).agg(Qtd=("Motivo", "size"), Valor=("Valor (R$)", "sum")).reset_index()
               .sort_values(["Carga", "Qtd"], ascending=[True, False]))
        _tabela(ws2, 4, mot, {"Carga": 30, "Motivo": 70}, {"Valor": moeda})
    else:
        ws.cell(4, 1, "Nenhuma exceção.")

    ws = wb.create_sheet("Arquivos lidos")
    _titulo(ws, "ARQUIVOS RECEBIDOS", "Tudo o que estava na pasta de entrada e como foi identificado.")
    lin = _tabela(ws, 4, pd.DataFrame(inventario) if inventario else pd.DataFrame(columns=["arquivo"]), {"arquivo": 40, "situacao": 60})
    if faltas:
        ws.cell(lin, 1, "Tabelas ou colunas que faltaram").font = Font(name=F, bold=True, size=12, color=AZUL)
        _tabela(ws, lin + 1, pd.DataFrame(faltas), {"efeito": 70})

    for s in wb.worksheets:
        s.sheet_view.showGridLines = False
    arq.parent.mkdir(parents=True, exist_ok=True)
    wb.save(arq)
    return arq
