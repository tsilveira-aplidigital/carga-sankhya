"""Gera banco/templates.sql: uma tabela no schema carga para cada template de importação da Sankhya.

Uso: python -m banco.gerar_templates

Fonte: mapeamento/Inventario_Campos_Templates.xlsx (todas as colunas dos templates "Todas as colunas",
inclusive os campos AD_), na ordem do template. Todas as colunas são texto, como no CSV do importador.
O comentário de cada coluna diz se ela é essencial e de onde vem no TOTVS.
Rodar de novo sempre que a Sankhya mandar um template novo ou alterado.
"""
from pathlib import Path

import pandas as pd

RAIZ = Path(__file__).resolve().parent.parent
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
    return "'" + str(t).replace("'", "''") + "'"


def main():
    inv = pd.read_excel(RAIZ / "mapeamento" / "Inventario_Campos_Templates.xlsx", sheet_name="Inventario",
                        header=3, dtype=str)
    inv = inv[inv["Tabela"].isin(TEMPLATE) & inv["Ordem no template"].notna()]  # fora do template: só existe em produção
    inv["Ordem no template"] = inv["Ordem no template"].astype(int)
    out = ["-- GERADO por banco/gerar_templates.py a partir do inventário dos templates. Não editar à mão.",
           "-- Uma tabela por template de importação da Sankhya, colunas na ordem do template (todas texto).",
           "CREATE SCHEMA IF NOT EXISTS carga;", ""]
    resumo = []
    for tab, g in inv.groupby("Tabela", sort=False):
        g = g.sort_values("Ordem no template")
        nome = f"carga.{tab.lower()}"
        cols = [c.strip().lower() for c in g["Coluna"]]
        assert len(cols) == len(set(cols)), f"coluna repetida em {tab}"
        out.append(f"CREATE TABLE IF NOT EXISTS {nome} (")
        out.append(",\n".join(f'    "{c}" text' for c in cols))
        out.append(");")
        out += [f'ALTER TABLE {nome} ADD COLUMN IF NOT EXISTS "{c}" text;' for c in cols]
        out.append(f"COMMENT ON TABLE {nome} IS {q('Template Sankhya: templates-sankhya/' + TEMPLATE[tab])};")
        for c, (_, r) in zip(cols, g.iterrows()):
            partes = []
            if str(r.get("Essencial?")) == "Sim":
                partes.append("Essencial")
            if str(r.get("Campo AD_?")) == "Sim":
                partes.append("Campo customizado Apli")
            if pd.notna(r.get("Origem no TOTVS")):
                partes.append("Origem TOTVS: " + str(r["Origem no TOTVS"]))
            if partes:
                out.append(f'COMMENT ON COLUMN {nome}."{c}" IS {q(" · ".join(partes))};')
        out.append("")
        resumo.append((tab, len(cols), int((g["Essencial?"] == "Sim").sum()), int((g["Campo AD_?"] == "Sim").sum())))
    out.append("-- TGFFIN (títulos a pagar e a receber): aguardando o template da Sankhya.")
    (RAIZ / "banco" / "templates.sql").write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"{'tabela':8} {'colunas':>7} {'essenciais':>10} {'AD_':>5}")
    for t in resumo:
        print(f"{t[0]:8} {t[1]:>7} {t[2]:>10} {t[3]:>5}")


if __name__ == "__main__":
    main()
