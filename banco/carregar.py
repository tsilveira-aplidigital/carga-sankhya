"""Carrega uma pasta de extração da DSF no PostgreSQL (schema bruto).

Uso: python -m banco.carregar dados/dsf/20261218 [--data 2026-12-18]

- Cada arquivo vira a tabela bruto.<tabela Protheus> (sa1, se1, ...), com as colunas
  emp ('01' Aplidigital, '02' Content) e data_extracao na frente de TODAS as colunas do arquivo
  (inclusive campos customizados). Colunas que só existem numa empresa são criadas e ficam nulas na outra.
- Valores são gravados como texto, sem os espaços à direita do Protheus; NUL (0x00) é removido.
- Recarregar a mesma pasta substitui só aquela empresa + data; outras datas ficam no banco.
"""
import argparse, csv, gzip, io, os, re, sys
from datetime import date
from pathlib import Path

import psycopg
from psycopg import sql

csv.field_size_limit(10**9)
RAIZ = Path(__file__).resolve().parent

# prefixo do arquivo da DSF -> tabela Protheus
TABELAS = {"01": "sa1", "02": "sa2", "03": "sed", "04": "sa6", "05": "see", "06": "sb1",
           "07": "sb5", "08": "sx3", "09": "se1", "10": "se2", "11": "sc7", "12": "sc5", "13": "sb2"}
EMPRESAS = {"aplidigital": "01", "content": "02"}
PADRAO = re.compile(r"^(\d{2})\s*-\s*.*?\b(aplidigital|content)\.csv(\.gz)?$", re.I)


def ler_conexao():
    arq = RAIZ / "conexao.env"
    if not arq.exists():
        sys.exit(f"Falta {arq}. Copie banco\\conexao_exemplo.txt para banco\\conexao.env e ajuste a senha.")
    cfg = {}
    for linha in arq.read_text(encoding="utf-8").splitlines():
        linha = linha.strip()
        if linha and not linha.startswith("#") and "=" in linha:
            k, v = linha.split("=", 1)
            cfg[k.strip()] = v.strip()
    return dict(host=cfg.get("PGHOST", "localhost"), port=cfg.get("PGPORT", "5432"),
                dbname=cfg["PGDATABASE"], user=cfg["PGUSER"], password=cfg.get("PGPASSWORD", ""))


class SemNul(io.TextIOBase):
    """Envolve o arquivo removendo NUL e contando quantos saíram."""
    def __init__(self, f):
        self.f, self.removidos = f, 0
    def __iter__(self):
        for linha in self.f:
            if "\x00" in linha:
                self.removidos += linha.count("\x00")
                linha = linha.replace("\x00", "")
            yield linha


def abrir(caminho: Path):
    if caminho.suffix == ".gz":
        return io.TextIOWrapper(gzip.open(caminho, "rb"), encoding="utf-8-sig", newline="")
    return open(caminho, encoding="utf-8-sig", newline="")


def nomes_colunas(cabecalho):
    vistos, saida = {}, []
    for c in cabecalho:
        n = re.sub(r"\W", "_", c.strip().lower()) or "coluna"
        if n in ("emp", "data_extracao"):
            n = "x_" + n
        vistos[n] = vistos.get(n, 0) + 1
        saida.append(n if vistos[n] == 1 else f"{n}_{vistos[n]}")
    return saida


def preparar_tabela(cur, tabela, colunas):
    ident = sql.Identifier("bruto", tabela)
    cur.execute(sql.SQL("CREATE TABLE IF NOT EXISTS {} (emp char(2) NOT NULL, data_extracao date NOT NULL)").format(ident))
    cur.execute("SELECT column_name FROM information_schema.columns WHERE table_schema='bruto' AND table_name=%s", (tabela,))
    existentes = {r[0] for r in cur.fetchall()}
    for c in colunas:
        if c not in existentes:
            cur.execute(sql.SQL("ALTER TABLE {} ADD COLUMN {} text").format(ident, sql.Identifier(c)))
    cur.execute(sql.SQL("CREATE INDEX IF NOT EXISTS {} ON {} (data_extracao, emp)").format(
        sql.Identifier(f"ix_{tabela}_carga"), ident))


def carregar_arquivo(conn, caminho: Path, tabela, emp, data_ext):
    with abrir(caminho) as bruto:
        f = SemNul(bruto)
        leitor = csv.reader(iter(f))
        colunas = nomes_colunas(next(leitor))
        with conn.cursor() as cur:
            preparar_tabela(cur, tabela, colunas)
            ident = sql.Identifier("bruto", tabela)
            cur.execute(sql.SQL("DELETE FROM {} WHERE emp=%s AND data_extracao=%s").format(ident), (emp, data_ext))
            cols = sql.SQL(", ").join(sql.Identifier(c) for c in ["emp", "data_extracao", *colunas])
            n, ruins = 0, 0
            with cur.copy(sql.SQL("COPY {} ({}) FROM STDIN").format(ident, cols)) as cp:
                for linha in leitor:
                    if len(linha) != len(colunas):
                        ruins += 1
                        continue
                    cp.write_row([emp, data_ext, *(v.rstrip() for v in linha)])
                    n += 1
            if ruins:
                raise ValueError(f"{caminho.name}: {ruins} linhas com número de colunas diferente do cabeçalho")
            cur.execute("""INSERT INTO controle.carga_arquivo
                           (data_extracao, arquivo, tabela, emp, linhas, colunas, nul_removidos)
                           VALUES (%s,%s,%s,%s,%s,%s,%s)""",
                        (data_ext, caminho.name, tabela, emp, n, len(colunas), f.removidos))
    return n, len(colunas), f.removidos


def aplicar_depara(conn):
    """Cria as tabelas dos templates (schema carga), recria as visões de de-para e recarrega as sugestões."""
    from banco.sugestoes import recarregar
    conn.execute((RAIZ / "templates.sql").read_text(encoding="utf-8"))
    conn.execute((RAIZ / "depara.sql").read_text(encoding="utf-8"))
    recarregar(conn)
    conn.commit()


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("pasta")
    ap.add_argument("--data", help="data da extração AAAA-MM-DD (padrão: nome da pasta AAAAMMDD)")
    a = ap.parse_args()
    pasta = Path(a.pasta)
    if a.data:
        data_ext = date.fromisoformat(a.data)
    else:
        m = re.fullmatch(r"(\d{4})(\d{2})(\d{2})", pasta.name)
        if not m:
            sys.exit("Informe --data AAAA-MM-DD (a pasta não tem nome AAAAMMDD).")
        data_ext = date(*map(int, m.groups()))

    arquivos, ignorados = [], []
    for p in sorted(pasta.iterdir()):
        m = PADRAO.match(p.name)
        if m and m.group(1) in TABELAS:
            arquivos.append((p, TABELAS[m.group(1)], EMPRESAS[m.group(2).lower()]))
        elif p.is_file():
            ignorados.append(p.name)
    if not arquivos:
        sys.exit(f"Nenhum arquivo da DSF reconhecido em {pasta}")

    with psycopg.connect(**ler_conexao()) as conn:
        conn.execute((RAIZ / "schema.sql").read_text(encoding="utf-8"))
        conn.commit()
        print(f"Carga {data_ext:%d/%m/%Y} de {pasta}\n")
        print(f"{'arquivo':48} {'tabela':7} {'emp':3} {'linhas':>8} {'colunas':>7}")
        for p, tab, emp in arquivos:
            n, c, nul = carregar_arquivo(conn, p, tab, emp, data_ext)
            conn.commit()
            obs = f"  ({nul} NUL removidos)" if nul else ""
            print(f"{p.name[:48]:48} {tab:7} {emp:3} {n:>8,} {c:>7}{obs}".replace(",", "."))
        aplicar_depara(conn)
    if ignorados:
        print("\nIgnorados (nome fora do padrão):", ", ".join(ignorados))
    print("\nCarga concluída.")


if __name__ == "__main__":
    main()
