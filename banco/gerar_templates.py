"""Gera banco/templates.sql: uma tabela no schema carga para cada template de importação da Sankhya,
mais o dicionário carga.dicionario com as regras de cada coluna (tipo, tamanho, essencial, default, valores permitidos).

Uso: python -m banco.gerar_templates

Fontes, por ordem de autoridade:
  1. o .csv do template "Todas as colunas" (colunas e ordem);
  2. o LEIA-ME.html do mesmo template (tipo, tamanho, descrição, essencial, default, valores permitidos);
  3. mapeamento/Inventario_Campos_Templates.xlsx (origem no TOTVS e o TCBLAN, que veio em Excel).
Rodar de novo sempre que a Sankhya mandar um template novo ou alterado.
"""
import html, re
from pathlib import Path

import pandas as pd

RAIZ = Path(__file__).resolve().parent.parent
TPL = RAIZ / "templates-sankhya"
TEMPLATE = {
    "TGFPAR": "cadastros/TABELA_PARCEIROS_Importador_de_dados_Todas_colunas/parceiros.csv",
    "TGFPRO": "cadastros/TABELA_PRODUTOS_Importador_de_dados_Todas_colunas/produtos.csv",
    "TCSCON": "contratos/TCSCON (2)/TCSCON.csv",
    "TCSPSC": "contratos/TCSPSC (1)/TCSPSC.csv",
    "TCSPRE": "contratos/TCSPRE/TCSPRE.csv",
    "TCSOCC": "contratos/TCSOCC (2)/TCSOCC.csv",
    "TGFEST": "estoque/TGFEST/TGFEST.csv",
    "TGFCUS": "custos/TGFCUS.csv",
    "TGFMBC": "mov-bancarias/TABELA_MOVIMENTACOES_BANCARIAS_Importador_de_dados_Todos_campos/movimentacoes_bancarias.csv",
    "TCBLAN": "contabil/LAYOUT TCBLAN ORIGINAL.xlsx",
}


def q(t):
    return "NULL" if t is None or t == "" else "'" + str(t).replace("'", "''") + "'"


def ler_leiame(arq: Path):
    """Linhas da tabela de colunas do LEIA-ME: coluna -> (tipo, tamanho, descrição, essencial, default, valores)."""
    if not arq.exists():
        return {}
    t = arq.read_text(encoding="utf-8", errors="replace")
    meta = {}
    for tr in re.findall(r"<tr[^>]*>(.*?)</tr>", t, re.S | re.I):
        cel = [re.sub(r"<[^>]+>", "", html.unescape(re.sub(r"<br\s*/?>", "\n", c))).strip()
               for c in re.findall(r"<td[^>]*>(.*?)</td>", tr, re.S | re.I)]
        if len(cel) >= 7 and re.fullmatch(r"[A-Z0-9_]+", cel[0]) and cel[0] not in meta:
            col, tipo, tam, desc, ess, dflt, vals = cel[:7]
            meta[col] = dict(tipo=tipo or None, tamanho=tam or None, descricao=re.sub(r"\s+", " ", desc) or None,
                             essencial=ess.lower() == "x", default=dflt.strip("'") or None,
                             valores=";".join(v.split("->")[0].strip() for v in vals.splitlines() if "->" in v) or None,
                             valores_desc=re.sub(r"\n", " | ", vals) or None)
    return meta


def cabecalho_csv(arq: Path):
    raw = arq.read_bytes()
    try:
        s = raw.decode("utf-8-sig")
    except UnicodeDecodeError:
        s = raw.decode("latin-1")
    return [c.strip() for c in s.splitlines()[0].split(";") if c.strip()]


def main():
    inv = pd.read_excel(RAIZ / "mapeamento" / "Inventario_Campos_Templates.xlsx", sheet_name="Inventario", header=3, dtype=str)
    inv = inv[inv["Tabela"].isin(TEMPLATE) & inv["Ordem no template"].notna()]
    origem = {(r["Tabela"], r["Coluna"]): r["Origem no TOTVS"] for _, r in inv.iterrows() if pd.notna(r["Origem no TOTVS"])}

    out = ["-- GERADO por banco/gerar_templates.py a partir dos templates da Sankhya. Não editar à mão.",
           "-- Uma tabela por template (colunas na ordem do template, todas texto) + dicionário com as regras de cada coluna.",
           "CREATE SCHEMA IF NOT EXISTS carga;",
           "CREATE TABLE IF NOT EXISTS carga.dicionario (tabela text, ordem int, coluna text, tipo text, tamanho text,",
           "    descricao text, essencial boolean, valor_default text, valores_permitidos text, valores_descricao text,",
           "    campo_ad boolean, origem_totvs text, PRIMARY KEY (tabela, coluna));",
           "TRUNCATE carga.dicionario;", ""]
    resumo = []
    for tab, rel in TEMPLATE.items():
        arq = TPL / rel
        if arq.suffix == ".csv":
            cols = cabecalho_csv(arq)
            meta = ler_leiame(arq.parent / "LEIA-ME.html")
        else:  # TCBLAN: layout em Excel, sem LEIA-ME
            g = inv[inv["Tabela"] == tab].assign(o=lambda d: d["Ordem no template"].astype(int)).sort_values("o")
            cols, meta = list(g["Coluna"]), {}
        nome = f"carga.{tab.lower()}"
        out.append(f"CREATE TABLE IF NOT EXISTS {nome} (")
        out.append(",\n".join(f'    "{c.lower()}" text' for c in cols))
        out.append(");")
        out += [f'ALTER TABLE {nome} ADD COLUMN IF NOT EXISTS "{c.lower()}" text;' for c in cols]
        out.append(f"COMMENT ON TABLE {nome} IS {q('Template Sankhya: templates-sankhya/' + rel)};")
        n_ess = 0
        for i, c in enumerate(cols, 1):
            m = meta.get(c, {})
            n_ess += bool(m.get("essencial"))
            partes = [p for p in [m.get("descricao"), "ESSENCIAL" if m.get("essencial") else None,
                                  f"{m['tipo']}({m['tamanho']})" if m.get("tipo") and m.get("tamanho") else m.get("tipo"),
                                  f"default {m['default']}" if m.get("default") else None,
                                  f"valores: {m['valores_desc']}" if m.get("valores_desc") else None,
                                  f"origem TOTVS: {origem[(tab, c)]}" if (tab, c) in origem else None] if p]
            if partes:
                out.append(f'COMMENT ON COLUMN {nome}."{c.lower()}" IS {q(" · ".join(partes))};')
            out.append("INSERT INTO carga.dicionario VALUES (" + ", ".join([
                q(tab), str(i), q(c), q(m.get("tipo")), q(m.get("tamanho")), q(m.get("descricao")),
                "true" if m.get("essencial") else "false", q(m.get("default")), q(m.get("valores")),
                q(m.get("valores_desc")), "true" if c.startswith("AD_") else "false", q(origem.get((tab, c)))]) + ");")
        out.append("")
        resumo.append((tab, len(cols), n_ess, sum(c.startswith("AD_") for c in cols), "LEIA-ME" if meta else "inventário"))
    out.append("-- TGFFIN (títulos a pagar e a receber): sem template da Sankhya; ver carga.tgffin_provisorio.")
    (RAIZ / "banco" / "templates.sql").write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"{'tabela':8} {'colunas':>7} {'essenciais':>10} {'AD_':>4}  fonte das regras")
    for t in resumo:
        print(f"{t[0]:8} {t[1]:>7} {t[2]:>10} {t[3]:>4}  {t[4]}")


if __name__ == "__main__":
    main()
