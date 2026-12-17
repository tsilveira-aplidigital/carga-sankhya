"""Leitura dos arquivos extraídos do Protheus (DSF) para o DuckDB.

Cada arquivo vira uma tabela no DuckDB com o nome do alias do Protheus (SA1, SE1...),
juntando as empresas numa coluna EMP ('01', '02'...).

Regras de limpeza aplicadas a TODO arquivo:
- nomes de coluna em maiúsculas e sem espaços;
- texto sem espaços à direita (o Protheus grava campos char com espaços);
- registros excluídos (D_E_L_E_T_ = '*') descartados.

Como o arquivo é identificado: o nome tem que conter o alias + o código da empresa,
no padrão físico do Protheus (SA1010, SE1020...). Ex.: "SA1010.csv", "SE1020_18122026.csv".
Se a DSF usar outro padrão, informe em mapeamento/arquivos.csv (arquivo;alias;empresa).
"""
from __future__ import annotations

import csv
import io
import re
from pathlib import Path

import duckdb

PADRAO_FISICO = re.compile(r"(?<![A-Z0-9])([A-Z][A-Z0-9]{2})(\d{2})0(?![0-9])", re.IGNORECASE)
ALIASES_CONHECIDOS = {
    "SA1", "SA2", "SA6", "SE1", "SE2", "SE5", "SE8", "SED", "SB1", "SB5", "SB2", "SB9",
    "SC5", "SC6", "SC7", "SZ2", "SZ3", "SBM", "SM0", "SX3", "CT1", "CTT",
}


def _detectar_encoding(amostra: bytes) -> str:
    try:
        amostra.decode("utf-8")
        return "utf-8-sig" if amostra.startswith(b"\xef\xbb\xbf") else "utf-8"
    except UnicodeDecodeError:
        return "latin-1"


def _detectar_separador(primeira_linha: str) -> str:
    candidatos = {";": primeira_linha.count(";"), ",": primeira_linha.count(","), "\t": primeira_linha.count("\t"), "|": primeira_linha.count("|")}
    return max(candidatos, key=candidatos.get)


def _mapa_manual(pasta_mapeamento: Path) -> dict[str, tuple[str, str]]:
    arq = pasta_mapeamento / "arquivos.csv"
    if not arq.exists():
        return {}
    mapa = {}
    with open(arq, encoding="utf-8-sig", newline="") as f:
        for linha in csv.DictReader(f, delimiter=";"):
            if linha.get("arquivo"):
                mapa[linha["arquivo"].strip().lower()] = (linha["alias"].strip().upper(), linha["empresa"].strip().zfill(2))
    return mapa


def identificar(arquivo: Path, mapa_manual: dict) -> tuple[str, str] | None:
    nome = arquivo.name.lower()
    if nome in mapa_manual:
        return mapa_manual[nome]
    if arquivo.stem.upper() == "SX3" or arquivo.stem.upper().startswith("SX3"):
        return ("SX3", "00")
    for m in PADRAO_FISICO.finditer(arquivo.stem.upper()):
        alias, emp = m.group(1).upper(), m.group(2)
        if alias in ALIASES_CONHECIDOS:
            return alias, emp
    return None


def _ler_csv(arquivo: Path) -> tuple[list[str], list[list[str]]]:
    bruto = arquivo.read_bytes()
    texto = bruto.decode(_detectar_encoding(bruto[:200000]), errors="replace")
    texto = texto.lstrip("\ufeff")
    sep = _detectar_separador(texto.split("\n", 1)[0])
    leitor = csv.reader(io.StringIO(texto), delimiter=sep, quotechar='"')
    cabecalho = [re.sub(r"\s+", "", c).upper() for c in next(leitor)]
    linhas = [[v.rstrip() for v in r] for r in leitor if any(x.strip() for x in r)]
    return cabecalho, linhas


def carregar(pasta_entrada: Path, pasta_mapeamento: Path, con: duckdb.DuckDBPyConnection) -> list[dict]:
    """Carrega todos os CSV/XLSX da pasta. Devolve o inventário do que foi lido."""
    mapa = _mapa_manual(pasta_mapeamento)
    por_alias: dict[str, list] = {}
    inventario = []
    for arq in sorted(pasta_entrada.rglob("*")):
        if arq.suffix.lower() not in (".csv", ".txt", ".xlsx") or not arq.is_file():
            continue
        ident = identificar(arq, mapa)
        if ident is None:
            inventario.append({"arquivo": arq.name, "alias": "", "empresa": "", "linhas": 0, "situacao": "IGNORADO: nome não identificado (ver mapeamento/arquivos.csv)"})
            continue
        alias, emp = ident
        if arq.suffix.lower() == ".xlsx":
            import pandas as pd
            df = pd.read_excel(arq, dtype=str).fillna("")
            cab = [re.sub(r"\s+", "", c).upper() for c in df.columns]
            linhas = [[str(v).rstrip() for v in r] for r in df.itertuples(index=False)]
        else:
            cab, linhas = _ler_csv(arq)
        por_alias.setdefault(alias, []).append((emp, cab, linhas, arq.name))

    for alias, partes in por_alias.items():
        colunas = []
        for _, cab, _, _ in partes:
            for c in cab:
                if c not in colunas:
                    colunas.append(c)
        if "EMP" not in colunas:
            colunas = ["EMP"] + colunas
        registros = []
        for emp, cab, linhas, nome in partes:
            idx = {c: i for i, c in enumerate(cab)}
            excluidos = 0
            for r in linhas:
                if "D_E_L_E_T_" in idx and idx["D_E_L_E_T_"] < len(r) and r[idx["D_E_L_E_T_"]].strip() == "*":
                    excluidos += 1
                    continue
                registros.append([emp if c == "EMP" and "EMP" not in idx else (r[idx[c]] if c in idx and idx[c] < len(r) else "") for c in colunas])
            inventario.append({"arquivo": nome, "alias": alias, "empresa": emp, "linhas": len(linhas) - excluidos,
                               "situacao": f"OK ({excluidos} excluídos descartados)" if excluidos else "OK"})
        import pandas as pd
        df = pd.DataFrame(registros, columns=colunas, dtype=str)
        con.register("_tmp", df)
        con.execute(f'CREATE OR REPLACE TABLE "{alias}" AS SELECT * FROM _tmp')
        con.unregister("_tmp")
    return inventario


def garantir_colunas(con: duckdb.DuckDBPyConnection, alias: str, colunas: list[str]) -> list[str]:
    """Cria como vazias as colunas que o mapeamento usa e que não vieram no arquivo. Devolve as que faltavam."""
    existentes = {r[0].upper() for r in con.execute(f"DESCRIBE \"{alias}\"").fetchall()}
    faltando = [c for c in colunas if c.upper() not in existentes]
    for c in faltando:
        con.execute(f'ALTER TABLE "{alias}" ADD COLUMN "{c}" VARCHAR DEFAULT \'\'')
    return faltando


def tabela_existe(con: duckdb.DuckDBPyConnection, nome: str) -> bool:
    return con.execute("SELECT count(*) FROM information_schema.tables WHERE table_name = ?", [nome]).fetchone()[0] > 0
