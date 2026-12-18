"""Carrega as exportações do Sankhya (Construtor de Consultas / DbExplorer) no PostgreSQL (schema sankhya).

Uso: python -m banco.carregar_sankhya dados/sankhya

Aceita .xls, .xlsx e .csv com qualquer nome (ex.: Resultado_da_Query_30.xls): a tabela é reconhecida
pelas colunas. Cada carga substitui a tabela inteira (é uma foto da produção do Sankhya).
"""
import argparse, sys
from pathlib import Path

import pandas as pd
import psycopg
from psycopg import sql

from banco.carregar import ler_conexao, RAIZ, aplicar_depara

# coluna que identifica a tabela -> nome no schema sankhya
ASSINATURAS = [
    ({"CODPARC", "CGC_CPF"}, "tgfpar"),
    ({"CODNAT", "DESCRNAT"}, "tgfnat"),
    ({"CODTIPTIT", "DESCRTIPTIT"}, "tgftit"),
    ({"CODCENCUS", "DESCRCENCUS"}, "tsicus"),
    ({"CODCTABCOINT"}, "tsicta"),
    ({"CODEMP", "CGC"}, "tsiemp"),
]


def ler_planilha(p: Path) -> pd.DataFrame:
    if p.suffix.lower() == ".csv":
        bruto = pd.read_csv(p, header=None, dtype=str, sep=None, engine="python", encoding="utf-8-sig")
    else:
        bruto = pd.read_excel(p, header=None, dtype=str)
    # o Sankhya põe título e "Emissão / Total de registros" antes do cabeçalho: procura a linha do cabeçalho
    for i in range(min(10, len(bruto))):
        linha = [str(v).strip().upper() for v in bruto.iloc[i].tolist() if pd.notna(v)]
        if any(any(c in linha for c in chave) and all(c in linha for c in chave) for chave, _ in ASSINATURAS):
            df = bruto.iloc[i + 1:].copy()
            df.columns = [str(c).strip().upper() for c in bruto.iloc[i].tolist()]
            df = df.loc[:, [c for c in df.columns if c and c != "NAN"]]
            return df.dropna(how="all")
    raise ValueError(f"{p.name}: não reconheci a tabela pelas colunas")


def tabela_de(df):
    cols = set(df.columns)
    for chave, nome in ASSINATURAS:
        if chave <= cols:
            return nome
    return None


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("pasta")
    pasta = Path(ap.parse_args().pasta)
    arquivos = [p for p in sorted(pasta.iterdir()) if p.suffix.lower() in (".xls", ".xlsx", ".csv")]
    if not arquivos:
        sys.exit(f"Nenhuma exportação do Sankhya em {pasta}")
    with psycopg.connect(**ler_conexao()) as conn:
        conn.execute((RAIZ / "schema.sql").read_text(encoding="utf-8"))
        conn.execute("CREATE SCHEMA IF NOT EXISTS sankhya")
        print(f"{'arquivo':40} {'tabela':8} {'linhas':>7}")
        vistos = {}
        for p in arquivos:
            try:
                df = ler_planilha(p)
            except ValueError as e:
                print(f"{p.name[:40]:40} IGNORADO: {e}")
                continue
            tab = tabela_de(df)
            if tab in vistos:
                sys.exit(f"{p.name} e {vistos[tab]} são a mesma tabela ({tab}). Deixe só um na pasta.")
            vistos[tab] = p.name
            ident = sql.Identifier("sankhya", tab)
            with conn.cursor() as cur:
                cur.execute(sql.SQL("DROP TABLE IF EXISTS {} CASCADE").format(ident))
                cols = [c.lower() for c in df.columns]
                cur.execute(sql.SQL("CREATE TABLE {} ({})").format(
                    ident, sql.SQL(", ").join(sql.SQL("{} text").format(sql.Identifier(c)) for c in cols)))
                with cur.copy(sql.SQL("COPY {} ({}) FROM STDIN").format(
                        ident, sql.SQL(", ").join(sql.Identifier(c) for c in cols))) as cp:
                    for linha in df.itertuples(index=False):
                        cp.write_row([None if pd.isna(v) else str(v).strip() for v in linha])
            print(f"{p.name[:40]:40} {tab:8} {len(df):>7}")
        faltam = [n for _, n in ASSINATURAS if n not in vistos]
        conn.commit()
        aplicar_depara(conn)
    if faltam:
        print("\nAinda faltam:", ", ".join(faltam), "(ver extracao/sankhya_referencias.sql)")
    print("\nCarga do Sankhya concluída.")


if __name__ == "__main__":
    main()
