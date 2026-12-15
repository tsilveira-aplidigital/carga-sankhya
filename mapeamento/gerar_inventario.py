"""Gera mapeamento/Inventario_Campos_Templates.xlsx: TODAS as colunas de TODOS os templates.

Uso:  python mapeamento/gerar_inventario.py [pasta_com_extracoes_de_producao]

A pasta opcional recebe as extrações completas de produção do Sankhya (uma por tabela,
nome do arquivo = nome da tabela: TGFPAR.xlsx, TCSCON.xlsx...). Quando existe a extração,
o perfil de produção (preenchimento, valor dominante, classe) entra no inventário.
As extrações têm dados de clientes: ficam FORA do repositório.
"""
import glob, os, sys, warnings
import pandas as pd
import openpyxl
from openpyxl.styles import Font, PatternFill, Alignment, Border, Side
warnings.filterwarnings("ignore")

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TPL = os.path.join(RAIZ, "templates-sankhya")
PROD_DIR = sys.argv[1] if len(sys.argv) > 1 else None

TEMPLATES = [  # (tabela, arquivo "todas as colunas", arquivo "obrigatórias" ou None)
    ("TGFPAR", "cadastros/TABELA_PARCEIROS_Importador_de_dados_Todas_colunas/parceiros.csv",
               "cadastros/TABELA_PARCEIROS_Importador_de_dados_Colunas_obrigatorias/parceiros.csv"),
    ("TGFPRO", "cadastros/TABELA_PRODUTOS_Importador_de_dados_Todas_colunas/produtos.csv",
               "cadastros/TABELA_PRODUTOS_Importador_de_dados_Colunas_obrigatorias/produtos.csv"),
    ("TCSCON", "contratos/TCSCON (2)/TCSCON.csv", None),
    ("TCSPSC", "contratos/TCSPSC (1)/TCSPSC.csv", None),
    ("TCSPRE", "contratos/TCSPRE/TCSPRE.csv", None),
    ("TCSOCC", "contratos/TCSOCC (2)/TCSOCC.csv", None),
    ("TGFEST", "estoque/TGFEST/TGFEST.csv", None),
    ("TGFCUS", "custos/TGFCUS.csv", None),
    ("TGFMBC", "mov-bancarias/TABELA_MOVIMENTACOES_BANCARIAS_Importador_de_dados_Todos_campos/movimentacoes_bancarias.csv",
               "mov-bancarias/TABELA_MOVIMENTACOES_BANCARIAS_Importador_de_dados_Colunas_obrigatorias/movimentacoes_bancarias.csv"),
    ("TCBLAN", "contabil/LAYOUT TCBLAN ORIGINAL.xlsx", None),
]

def cabecalho(rel):
    p = os.path.join(TPL, rel)
    if p.endswith(".xlsx"):
        ws = openpyxl.load_workbook(p).active
        return [c.value for c in ws[3] if c.value]
    raw = open(p, "rb").read()
    try: t = raw.decode("utf-8-sig")
    except UnicodeDecodeError: t = raw.decode("latin-1")
    return t.splitlines()[0].split(";")

# Origem no TOTVS já mapeada (conferida em docs/totvs da Red Rex) — tabela, coluna → origem
ORIGEM = {
 "TGFPAR": {"AD_IDEXTERNO": "A1_CGC/A2_CGC (só dígitos); sem doc: alias-emp-cod+loja", "ATIVO": "A1_MSBLQL/A2_MSBLQL", "CLIENTE": "existe em SA1",
            "FORNECEDOR": "existe em SA2", "NOMEPARC": "A1_NREDUZ/A2_NREDUZ", "RAZAOSOCIAL": "A1_NOME/A2_NOME", "TIPPESSOA": "A1_PESSOA/A2_TIPO",
            "CGC_CPF": "A1_CGC/A2_CGC", "IDENTINSCESTAD": "A1_INSCR/A2_INSCR", "INSCMUN": "A1_INSCRM/A2_INSCRM", "CEP": "A1_CEP/A2_CEP",
            "NUMEND": "A1_END/A2_END (após a vírgula)", "COMPLEMENTO": "A1_COMPLEM/A2_COMPLEM", "EMAIL": "A1_EMAIL/A2_EMAIL",
            "TELEFONE": "A1_DDD+A1_TEL", "ID_EXTERNO_CODCID": "Busca CEP (A1_COD_MUN)", "ID_EXTERNO_CODBAI": "Busca CEP (A1_BAIRRO)",
            "ID_EXTERNO_CODEND": "Busca CEP (A1_END)", "CPL_CEPENTREGA": "A1_CEPE", "CPL_ID_EXTERNO_CODBAIENTREGA": "A1_BAIRROE",
            "CPL_ID_EXTERNO_CODENDENTREGA": "A1_ENDENT", "AD_NIVELREV": "A DEFINIR — regra de desconto comercial (ver dicionário)"},
 "TGFPRO": {"AD_IDEXTERNO": "B1_COD (forma com/sem -S pelo merge)", "REFERENCIA": "SKU (base unificada), 15 car.", "AD_REFERENCIA_COMPLETA": "SKU (base unificada)",
            "DESCRPROD": "B1_DESC", "CIENTIFICO": "B5_CEME (80 car.)", "AD_CIENTIFICO": "B5_CEME completo", "FABRICANTE": "B1_FABRIC",
            "USOPROD": "B1_TIPO (SV→S, demais→R)", "NCM": "B1_POSIPI", "CODNBS": "B5_NBS", "CODLST": "B1_CODISS", "ORIGPROD": "B1_ORIGEM",
            "MARGLUCRO": "B1_OUTIMP", "CODGRUPOPROD": "de-para B1_GRUPO/fabricante", "ID_EXTERNO_CODGRUPOPROD": "trocar por CODGRUPOPROD",
            "AD_PILAR": "base de produtos (planilha)", "AD_SOLUCAO": "base de produtos (planilha)", "AD_SIGLA": "base de produtos (planilha)",
            "AD_TECNOLOGIA": "base de produtos (planilha)", "AD_TPSKU": "base de produtos (planilha)", "AD_TIPGRUPO": "base de produtos (planilha)"},
 "TCSCON": {"AD_IDEXTERNO": "cliente+loja+revenda final (TRM)", "NUMCONTRATO": "reconstruído (TRM)", "CODPARC": "E1_CLIENTE+E1_LOJA → CNPJ",
            "CODEMP": "empresa 02 (Content)", "DTTERMINO": "último E1_VENCREA TRM", "DIAPAG": "dia do E1_VENCREA", "CODNAT": "E1_NATUREZ → de-para SED"},
 "TCSPSC": {"AD_IDEXTERNO": "contrato+part number+série", "NUMCONTRATO": "reconstruído (TRM)", "CODPROD": "E1_PNUMBER → SKU → CODPROD",
            "NUMSERIE": "E1_SNUMBER", "VLRUNIT": "E1_VALOR da próxima parcela", "AD_DTATIVACAO": "planilha de controle (data de ativação do Termo)",
            "AD_PREVREA": "planilha de controle (próximo reajuste)"},
 "TCSPRE": {"NUMCONTRATO": "reconstruído (TRM)", "CODPROD": "E1_PNUMBER → CODPROD", "REFERENCIA": "data de vigência (1º venc. após o corte)", "VALOR": "E1_VALOR"},
 "TCBLAN": {"CODCTACTB": "CQ1/CT2 + de-para CT1", "VLRLANC": "saldo por conta 31/12", "TIPLANC": "D/R pelo saldo", "CODCENCUS": "CTT", "AD_CODPARC": "parceiro das contas de clientes/fornecedores"},
}

perfil_prod = {}
if PROD_DIR:
    for f in glob.glob(os.path.join(PROD_DIR, "*.xlsx")):
        tab = os.path.splitext(os.path.basename(f))[0].upper()
        df = pd.read_excel(f, dtype=str).apply(lambda s: s.str.strip()).replace({"": None})
        n = len(df); perfil_prod[tab] = {}
        for c in df.columns:
            vc = df[c].value_counts(); nn = int(df[c].notna().sum())
            perfil_prod[tab][c] = (n, nn / n if n else 0, len(vc), str(vc.index[0])[:50] if len(vc) else "")

def status(tab, col, orig, pp):
    if orig: return "Mapeado no TOTVS"
    if pp is None: return "Pendente: falta extração de produção"
    n, pre, dist, top = pp
    if pre == 0: return "Vazio em produção"
    if dist == 1 and pre >= 0.9: return "Constante em produção"
    return "Usado em produção: definir regra"

rows = []
for tab, rel, rel_obr in TEMPLATES:
    cols = cabecalho(rel)
    obr = set(cabecalho(rel_obr)) if rel_obr else set()
    prod_cols = set(perfil_prod.get(tab, {}).keys())
    for i, c in enumerate(cols, 1):
        orig = ORIGEM.get(tab, {}).get(c, "")
        pp = perfil_prod.get(tab, {}).get(c)
        rows.append([tab, i, c, "Sim" if c.startswith("AD_") else "", "Sim" if c in obr else ("—" if not obr else ""),
                     orig, f"{pp[1]:.0%}" if pp else "", pp[3] if pp else "", status(tab, c, orig, pp)])
    for c in sorted(prod_cols - set(cols)):   # existe em produção e NÃO está no template
        pp = perfil_prod[tab][c]
        if pp[1] > 0:
            rows.append([tab, "", c, "Sim" if c.startswith("AD_") else "", "", ORIGEM.get(tab, {}).get(c, ""),
                         f"{pp[1]:.0%}", pp[3], "Fora do template e usado em produção"])

F = "Arial"; NAVY = "2C3B73"; thin = Side(style="thin", color="BFBFBF"); B = Border(left=thin, right=thin, top=thin, bottom=thin)
wb = openpyxl.Workbook(); ws = wb.active; ws.title = "Inventario"
ws["A1"] = "INVENTÁRIO DE CAMPOS — TODOS OS TEMPLATES DE CARGA"; ws["A1"].font = Font(name=F, bold=True, size=14, color=NAVY)
ws["A2"] = ("Toda coluna do template 'Todas as colunas' entra na carga, inclusive os campos AD_ da Apli. "
            "Gerado por mapeamento/gerar_inventario.py.")
ws["A2"].font = Font(name=F, italic=True, size=9, color="595959")
H = ["Tabela", "Ordem no template", "Coluna", "Campo AD_?", "Essencial?", "Origem no TOTVS", "Preench. produção", "Valor dominante produção", "Status"]
W = [9, 9, 28, 9, 10, 46, 11, 26, 34]
for i, (h, w) in enumerate(zip(H, W), 1):
    x = ws.cell(4, i, h); x.font = Font(name=F, bold=True, color="FFFFFF", size=10); x.fill = PatternFill("solid", fgColor=NAVY)
    x.alignment = Alignment(wrap_text=True, horizontal="center", vertical="center"); x.border = B
    ws.column_dimensions[x.column_letter].width = w
COR = {"Mapeado no TOTVS": "E3F2E9", "Pendente: falta extração de produção": "FFF2CC", "Usado em produção: definir regra": "FCE4E4",
       "Fora do template e usado em produção": "FCE4E4"}
for r, row in enumerate(rows, 5):
    for c, v in enumerate(row, 1):
        x = ws.cell(r, c, v); x.font = Font(name=F, size=10, bold=(c == 3 and row[3] == "Sim")); x.border = B
        x.alignment = Alignment(vertical="top", wrap_text=c in (6, 8, 9))
        if c == 9 and v in COR: x.fill = PatternFill("solid", fgColor=COR[v])
        if c == 4 and v == "Sim": x.fill = PatternFill("solid", fgColor="DDEBF7")
ws.freeze_panes = "D5"; ws.auto_filter.ref = f"A4:I{4 + len(rows)}"

rs = wb.create_sheet("Resumo", 0)
rs["A1"] = "RESUMO POR TABELA"; rs["A1"].font = Font(name=F, bold=True, size=14, color=NAVY)
df = pd.DataFrame(rows, columns=H)
heads = ["Tabela", "Colunas no template", "Campos AD_", "Campos AD_ (nomes)", "Mapeados no TOTVS", "Com perfil de produção", "Pendentes"]
for i, h in enumerate(heads, 1):
    x = rs.cell(3, i, h); x.font = Font(name=F, bold=True, color="FFFFFF"); x.fill = PatternFill("solid", fgColor=NAVY); x.border = B
    x.alignment = Alignment(wrap_text=True)
for col, w in zip("ABCDEFG", [10, 12, 10, 60, 12, 14, 12]): rs.column_dimensions[col].width = w
for r, (tab, *_ ) in enumerate(TEMPLATES, 4):
    d = df[(df.Tabela == tab) & (df["Ordem no template"] != "")]
    ad = d[d["Campo AD_?"] == "Sim"].Coluna.tolist()
    vals = [tab, len(d), len(ad), ", ".join(ad), int((d.Status == "Mapeado no TOTVS").sum()),
            "Sim" if tab in perfil_prod else "Não", int((d.Status == "Pendente: falta extração de produção").sum())]
    for c, v in enumerate(vals, 1):
        x = rs.cell(r, c, v); x.font = Font(name=F, size=10, bold=c == 1); x.border = B; x.alignment = Alignment(wrap_text=True, vertical="top")
for s in wb.worksheets: s.sheet_view.showGridLines = False
out = os.path.join(RAIZ, "mapeamento", "Inventario_Campos_Templates.xlsx")
wb.save(out)
print(out, len(rows), "linhas")
print(df.groupby("Tabela").Status.value_counts().to_string())
