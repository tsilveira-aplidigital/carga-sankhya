"""De-paras, parâmetros, exportações do Sankhya e funções SQL de apoio."""
from __future__ import annotations

import csv
from pathlib import Path

import duckdb
import pandas as pd

# Cada de-para: arquivo em mapeamento/de-para/, colunas-chave do TOTVS e a coluna Sankhya a preencher.
DE_PARAS = {
    "empresas": {"chave": ["EMP", "FILIAL"], "destino": "CODEMP", "extra": ["DESCRICAO"]},
    "naturezas": {"chave": ["NATUREZA_TOTVS"], "destino": "CODNAT", "extra": ["DESCRICAO_TOTVS"]},
    "contas_bancarias": {"chave": ["EMP", "BANCO", "AGENCIA", "CONTA"], "destino": "CODCTABCOINT", "extra": ["NOME_CONTA"]},
    "tipos_titulo": {"chave": ["CARTEIRA", "TIPO_TOTVS"], "destino": "CODTIPTIT", "extra": ["DESCRICAO"]},
}


def ler_tabela(arq: Path) -> pd.DataFrame:
    if arq.suffix.lower() == ".xlsx":
        df = pd.read_excel(arq, dtype=str)
    else:
        df = pd.read_csv(arq, sep=";", dtype=str, encoding="utf-8-sig", keep_default_na=False)
    df.columns = [str(c).strip().upper() for c in df.columns]
    return df.fillna("").apply(lambda s: s.str.strip())


def criar_macros(con: duckdb.DuckDBPyConnection) -> None:
    # número: aceita 1234.56, 1.234,56 e 1234,56
    con.execute("""CREATE OR REPLACE MACRO num(x) AS COALESCE(TRY_CAST(
        CASE WHEN x LIKE '%,%' THEN replace(replace(trim(x), '.', ''), ',', '.') ELSE trim(x) END AS DOUBLE), 0)""")
    # data do Protheus (AAAAMMDD) → DD/MM/AAAA
    con.execute("""CREATE OR REPLACE MACRO dt(x) AS COALESCE(strftime(try_strptime(trim(x), '%Y%m%d'), '%d/%m/%Y'), '')""")
    con.execute("CREATE OR REPLACE MACRO dig(x) AS regexp_replace(COALESCE(x, ''), '[^0-9]', '', 'g')")
    con.execute("CREATE OR REPLACE MACRO vazio(x) AS (x IS NULL OR trim(x) = '')")


def carregar_de_paras(pasta: Path, con: duckdb.DuckDBPyConnection) -> None:
    for nome, spec in DE_PARAS.items():
        cols = spec["chave"] + [spec["destino"]] + spec["extra"]
        arq = next((p for p in (pasta / f"{nome}.csv", pasta / f"{nome}.xlsx") if p.exists()), None)
        df = ler_tabela(arq) if arq else pd.DataFrame(columns=cols)
        for c in cols:
            if c not in df.columns:
                df[c] = ""
        df = df[df[spec["destino"]] != ""]
        con.register("_dp", df[cols])
        con.execute(f"CREATE OR REPLACE TABLE dp_{nome} AS SELECT * FROM _dp")
        con.unregister("_dp")


def carregar_parametros(arq: Path) -> dict[str, str]:
    if not arq.exists():
        return {}
    with open(arq, encoding="utf-8-sig", newline="") as f:
        return {r["CHAVE"].strip(): r["VALOR"].strip() for r in csv.DictReader(f, delimiter=";") if r.get("CHAVE")}


def carregar_sankhya(pasta: Path | None, con: duckdb.DuckDBPyConnection) -> list[str]:
    """Exportações da produção do Sankhya (TGFPAR.xlsx, TSICTA.xlsx...) viram tabelas SK_<NOME>."""
    carregadas = []
    if pasta and pasta.exists():
        for arq in sorted(pasta.iterdir()):
            if arq.suffix.lower() in (".csv", ".xlsx"):
                df = ler_tabela(arq)
                nome = "SK_" + arq.stem.upper().split("_")[0]
                con.register("_sk", df)
                con.execute(f'CREATE OR REPLACE TABLE "{nome}" AS SELECT * FROM _sk')
                con.unregister("_sk")
                carregadas.append(nome)
    if "SK_TGFPAR" not in carregadas:   # tabela vazia: o SQL continua funcionando, sem resolver CODPARC
        con.execute('CREATE OR REPLACE TABLE "SK_TGFPAR" (CODPARC VARCHAR, CGC_CPF VARCHAR, AD_IDEXTERNO VARCHAR)')
    else:
        for c in ("CODPARC", "CGC_CPF", "AD_IDEXTERNO"):
            cols = {r[0].upper() for r in con.execute('DESCRIBE "SK_TGFPAR"').fetchall()}
            if c not in cols:
                con.execute(f'ALTER TABLE "SK_TGFPAR" ADD COLUMN "{c}" VARCHAR DEFAULT \'\'')
    return carregadas


def gerar_de_para_pendente(con: duckdb.DuckDBPyConnection, pasta_saida: Path) -> dict[str, int]:
    """Lista os códigos do TOTVS encontrados nos dados que ainda não têm de-para."""
    consultas = {
        "empresas": """
            SELECT DISTINCT EMP, FILIAL, '' AS CODEMP, '' AS DESCRICAO FROM (
              SELECT EMP, E1_FILIAL AS FILIAL FROM SE1 WHERE num(E1_SALDO) > 0
              UNION SELECT EMP, E2_FILIAL FROM SE2 WHERE num(E2_SALDO) > 0
              UNION SELECT EMP, A6_FILIAL FROM SA6) t
            WHERE NOT EXISTS (SELECT 1 FROM dp_empresas d WHERE d.EMP = t.EMP AND (d.FILIAL = t.FILIAL OR d.FILIAL = ''))""",
        "naturezas": """
            SELECT n.NATUREZA_TOTVS, '' AS CODNAT, COALESCE(MAX(s.ED_DESCRIC), '') AS DESCRICAO_TOTVS FROM (
              SELECT E1_NATUREZ AS NATUREZA_TOTVS FROM SE1 WHERE num(E1_SALDO) > 0
              UNION SELECT E2_NATUREZ FROM SE2 WHERE num(E2_SALDO) > 0) n
            LEFT JOIN SED s ON s.ED_CODIGO = n.NATUREZA_TOTVS
            WHERE n.NATUREZA_TOTVS <> '' AND n.NATUREZA_TOTVS NOT IN (SELECT NATUREZA_TOTVS FROM dp_naturezas)
            GROUP BY n.NATUREZA_TOTVS""",
        "contas_bancarias": """
            SELECT EMP, A6_COD AS BANCO, A6_AGENCIA AS AGENCIA, A6_NUMCON AS CONTA, '' AS CODCTABCOINT, A6_NOME AS NOME_CONTA FROM SA6 a
            WHERE NOT EXISTS (SELECT 1 FROM dp_contas_bancarias d WHERE d.EMP = a.EMP AND d.BANCO = a.A6_COD
                              AND d.AGENCIA = a.A6_AGENCIA AND d.CONTA = a.A6_NUMCON)""",
        "tipos_titulo": """
            SELECT DISTINCT CARTEIRA, TIPO_TOTVS, '' AS CODTIPTIT, '' AS DESCRICAO FROM (
              SELECT 'RECEBER' AS CARTEIRA, E1_TIPO AS TIPO_TOTVS FROM SE1 WHERE num(E1_SALDO) > 0
              UNION SELECT 'PAGAR', E2_TIPO FROM SE2 WHERE num(E2_SALDO) > 0) t
            WHERE NOT EXISTS (SELECT 1 FROM dp_tipos_titulo d WHERE d.CARTEIRA = t.CARTEIRA AND d.TIPO_TOTVS = t.TIPO_TOTVS)""",
    }
    from .leitura import tabela_existe
    pendentes = {}
    pasta_saida.mkdir(parents=True, exist_ok=True)
    for nome, sql in consultas.items():
        necessarias = {"empresas": ["SE1", "SE2", "SA6"], "naturezas": ["SE1", "SE2", "SED"],
                       "contas_bancarias": ["SA6"], "tipos_titulo": ["SE1", "SE2"]}[nome]
        if not all(tabela_existe(con, t) for t in necessarias):
            continue
        df = con.execute(sql).df()
        pendentes[nome] = len(df)
        if len(df):
            spec = DE_PARAS[nome]
            df = df[spec["chave"] + [spec["destino"]] + spec["extra"]]
            df.to_csv(pasta_saida / f"{nome}.csv", sep=";", index=False, encoding="utf-8-sig")
    return pendentes
