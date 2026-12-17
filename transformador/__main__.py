"""Transformador TOTVS (Protheus) → Sankhya.

Uso (Windows, na pasta do repositório):
    python -m transformador --entrada C:\\carga\\dsf --saida C:\\carga\\saida --corte 2026-12-18
Opcional:
    --sankhya C:\\carga\\sankhya   exportações da produção do Sankhya (TGFPAR.xlsx...) para resolver CODPARC

Gera em --saida:
    carga\\          arquivos no layout da Sankhya, com TODAS as colunas do template, prontos para importar
    apoio\\          as mesmas linhas com as colunas de conferência, e o que ficou fora da carga
    de-para-pendente\\  códigos do TOTVS sem de-para: preencher e copiar para mapeamento\\de-para\\
    relatorio_carga.xlsx  resumo, conciliação origem × carga, exceções e colunas faltantes
"""
from __future__ import annotations

import argparse
import datetime as dt
import sys
from pathlib import Path

import duckdb
import pandas as pd

from . import apoio, leitura
from .entidades import ENTIDADES, TABELAS_DE_APOIO
from .relatorio import gravar_relatorio

RAIZ = Path(__file__).resolve().parent.parent
PASTA_SQL = Path(__file__).resolve().parent / "sql"


def colunas_template(rel: str | None) -> list[str]:
    if not rel:
        return []
    texto = (RAIZ / "templates-sankhya" / rel).read_text(encoding="utf-8-sig")
    return [c.strip() for c in texto.splitlines()[0].split(";") if c.strip()]


def aplicar_defaults(df: pd.DataFrame, tabela: str, pasta_map: Path) -> pd.DataFrame:
    arq = pasta_map / "defaults" / f"{tabela}.csv"
    if not arq.exists():
        return df
    defaults = apoio.ler_tabela(arq)
    for _, r in defaults.iterrows():
        campo, valor = r.iloc[0].upper(), r.iloc[1]
        if campo in df.columns:
            df[campo] = df[campo].where(df[campo].astype(str).str.strip() != "", valor)
        else:
            df[campo] = valor
    return df


def formatar(df: pd.DataFrame, sep_decimal: str) -> pd.DataFrame:
    out = df.copy()
    for c in out.columns:
        if pd.api.types.is_float_dtype(out[c]):
            out[c] = out[c].map(lambda v: "" if pd.isna(v) else f"{v:.2f}".replace(".", sep_decimal))
        else:
            out[c] = out[c].fillna("").astype(str)
    return out


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(prog="transformador", description="Transforma extrações do Protheus nos templates de carga da Sankhya.")
    ap.add_argument("--entrada", required=True, type=Path, help="pasta com os arquivos da DSF")
    ap.add_argument("--saida", required=True, type=Path, help="pasta onde os arquivos serão gerados (fora do repositório)")
    ap.add_argument("--corte", required=True, help="data de corte AAAA-MM-DD (posição dos saldos)")
    ap.add_argument("--sankhya", type=Path, default=None, help="pasta com exportações da produção do Sankhya")
    ap.add_argument("--mapeamento", type=Path, default=RAIZ / "mapeamento", help="pasta de mapeamento (padrão: a do repositório)")
    ap.add_argument("--so", nargs="*", default=None, help="rodar só estas cargas (parceiros receber pagar bancos)")
    a = ap.parse_args(argv)

    if not a.entrada.exists():
        print(f"Pasta de entrada não encontrada: {a.entrada}")
        return 2
    corte = dt.datetime.strptime(a.corte, "%Y-%m-%d").date()
    params = apoio.carregar_parametros(a.mapeamento / "parametros.csv")
    sep_decimal = params.get("SEPARADOR_DECIMAL", ",")
    subst = {"CORTE": corte.strftime("%Y%m%d"), "CORTE_DDMMAAAA": corte.strftime("%d/%m/%Y")}
    subst.update({k: v for k, v in params.items()})

    saida = a.saida
    for p in ("carga", "apoio", "de-para-pendente"):
        (saida / p).mkdir(parents=True, exist_ok=True)

    con = duckdb.connect()
    apoio.criar_macros(con)
    print(f"Lendo arquivos de {a.entrada} ...")
    inventario = leitura.carregar(a.entrada, a.mapeamento, con)
    sk = apoio.carregar_sankhya(a.sankhya, con)
    apoio.carregar_de_paras(a.mapeamento / "de-para", con)
    print(f"  {sum(1 for i in inventario if i['alias'])} arquivos lidos; exportações do Sankhya: {', '.join(sk) or 'nenhuma'}")

    # garante tabelas e colunas usadas pelos SQL, mesmo que a DSF não tenha mandado
    necessidades: dict[str, set] = {}
    for e in ENTIDADES:
        for alias, cols in e["origem"].items():
            necessidades.setdefault(alias, set()).update(cols)
    for alias, cols in TABELAS_DE_APOIO.items():
        necessidades.setdefault(alias, set()).update(cols)
    faltas = []
    for alias, cols in necessidades.items():
        if not leitura.tabela_existe(con, alias):
            con.execute(f'CREATE TABLE "{alias}" (EMP VARCHAR)')
            faltas.append({"tabela": alias, "coluna": "(tabela inteira)", "efeito": "não recebida: as cargas que dependem dela saem vazias"})
        for c in leitura.garantir_colunas(con, alias, sorted(cols)):
            faltas.append({"tabela": alias, "coluna": c, "efeito": "coluna não veio no arquivo: tratada como vazia"})

    resultados = []
    for e in ENTIDADES:
        if a.so and e["nome"] not in a.so:
            continue
        sql = (PASTA_SQL / e["sql"]).read_text(encoding="utf-8")
        for k, v in subst.items():
            sql = sql.replace("{" + k + "}", v)
        df = con.execute(sql).df()
        df["_EXCECAO"] = df["_EXCECAO"].fillna("")
        fora = df["_CATEGORIA"].isin(e["fora_da_carga"])
        com_excecao = (df["_EXCECAO"] != "") & ~fora
        carga = df[~fora & ~com_excecao].copy()

        cols_tpl = colunas_template(e.get("template")) or e.get("colunas_provisorias", [])
        cols_obr = set(colunas_template(e.get("obrigatorias"))) - set(e.get("obrigatorias_dispensadas", []))
        produzidas = [c for c in df.columns if not c.startswith("_")]
        fora_do_template = [c for c in produzidas if c not in cols_tpl]
        carga = aplicar_defaults(carga, e["tabela_sankhya"], a.mapeamento)
        for c in cols_tpl:
            if c not in carga.columns:
                carga[c] = ""
        obrig_vazias = [c for c in cols_obr if c in carga.columns and len(carga) and (carga[c].astype(str).str.strip() == "").all()]

        formatar(carga[cols_tpl], sep_decimal).to_csv(saida / "carga" / e["arquivo_saida"], sep=";", index=False,
                                                      encoding="utf-8", lineterminator="\n")
        formatar(df, sep_decimal).to_csv(saida / "apoio" / f"{e['nome']}_completo.csv", sep=";", index=False, encoding="utf-8-sig")

        conc = (df.assign(_DESTINO=["FORA DA CARGA" if f else ("EXCEÇÃO" if x else "CARGA") for f, x in zip(fora, com_excecao)])
                  .groupby(["_EMPRESA", "_CATEGORIA", "_DESTINO"], dropna=False)
                  .agg(qtd=("_VALOR", "size"), valor=("_VALOR", "sum")).reset_index())
        conc.insert(0, "carga", e["titulo"])
        resultados.append({
            "entidade": e, "total": len(df), "carga": len(carga), "fora": int(fora.sum()), "excecoes": int(com_excecao.sum()),
            "valor_total": float(df["_VALOR"].sum()), "valor_carga": float(df.loc[carga.index, "_VALOR"].sum()) if len(carga) else 0.0,
            "conciliacao": conc, "excecoes_df": df[com_excecao], "fora_do_template": fora_do_template,
            "obrig_vazias": obrig_vazias, "provisorio": e.get("template") is None,
        })
        print(f"  {e['titulo']}: {len(df)} registros → {len(carga)} na carga, {int(com_excecao.sum())} com exceção, {int(fora.sum())} fora da carga")

    pend = apoio.gerar_de_para_pendente(con, saida / "de-para-pendente")
    rel = gravar_relatorio(saida / "relatorio_carga.xlsx", a, corte, inventario, faltas, resultados, pend, params)
    print(f"Relatório: {rel}")
    if any(pend.values()):
        print("De-paras pendentes em " + str(saida / "de-para-pendente") + ": " + ", ".join(f"{k} ({v})" for k, v in pend.items() if v))
    return 0


if __name__ == "__main__":
    sys.exit(main())
