"""Recarrega as sugestões de de-para (mapeamento/de-para/*_sugestao.csv) no banco."""
import csv
from pathlib import Path

PASTA = Path(__file__).resolve().parent.parent / "mapeamento" / "de-para"
ARQUIVOS = {"naturezas_sugestao.csv": "depara.natureza_sugestao",
            "tipos_titulo_sugestao.csv": "depara.tipo_titulo_sugestao"}


def recarregar(conn):
    for arq, tabela in ARQUIVOS.items():
        p = PASTA / arq
        if not p.exists():
            continue
        with open(p, encoding="utf-8-sig", newline="") as f:
            linhas = list(csv.reader(f, delimiter=";"))
        cab, dados = linhas[0], [l for l in linhas[1:] if any(l)]
        with conn.cursor() as cur:
            cur.execute(f"TRUNCATE {tabela}")
            with cur.copy(f"COPY {tabela} ({', '.join(cab)}) FROM STDIN") as cp:
                for l in dados:
                    cp.write_row([v if v != "" else None for v in l])
