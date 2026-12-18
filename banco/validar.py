"""Valida uma tabela do schema carga contra as regras do template (carga.dicionario).

Uso: python -m banco.validar tgfmbc
Também é chamado pela simulação. Regras: essencial preenchido, tamanho de texto, número, data e valores permitidos.
"""
import re, sys

import psycopg
from psycopg import sql

from banco.carregar import ler_conexao

DATA = re.compile(r"^\d{2}/\d{2}/\d{4}( \d{2}:\d{2}(:\d{2})?)?$")


def problemas_valor(v, d):
    tipo, tam = (d["tipo"] or "").upper(), d["tamanho"] or ""
    if d["valores_permitidos"] and v not in d["valores_permitidos"].split(";"):
        return f"valor '{v}' fora da lista ({d['valores_permitidos'].replace(';', ', ')})"
    if tipo.startswith("VARCHAR") and tam.isdigit() and len(v) > int(tam):
        return f"texto com {len(v)} caracteres (máx. {tam})"
    if tipo in ("NUMBER", "FLOAT"):
        if not re.fullmatch(r"-?\d+([.,]\d+)?", v):
            return f"'{v}' não é número"
        inteiros = len(re.split(r"[.,]", v.lstrip("-"))[0])
        m = re.fullmatch(r"(\d+)(?:,(\d+))?", tam)
        if m and inteiros > int(m.group(1)) - int(m.group(2) or 0):
            return f"número com {inteiros} dígitos (máx. {tam})"
    if tipo == "DATE" and not DATA.match(v):
        return f"data '{v}' fora do formato DD/MM/AAAA"
    return None


def validar(conn, tabela):
    tabela = tabela.lower()
    with conn.cursor(row_factory=psycopg.rows.dict_row) as cur:
        cur.execute("SELECT * FROM carga.dicionario WHERE lower(tabela) = %s ORDER BY ordem", (tabela,))
        dic = cur.fetchall()
        if not dic:
            raise SystemExit(f"Sem dicionário para {tabela}: rode python -m banco.gerar_templates e a carga.")
        cur.execute(sql.SQL("SELECT * FROM {}").format(sql.Identifier("carga", tabela)))
        linhas = cur.fetchall()
    erros = []
    for i, r in enumerate(linhas, 1):
        chave = r.get("ad_idexterno") or f"linha {i}"
        for d in dic:
            v = (r.get(d["coluna"].lower()) or "").strip()
            if not v:
                if d["essencial"] and not d["valor_default"]:
                    erros.append((chave, d["coluna"], "essencial vazio"))
                continue
            p = problemas_valor(v, d)
            if p:
                erros.append((chave, d["coluna"], p))
    return len(linhas), erros


if __name__ == "__main__":
    with psycopg.connect(**ler_conexao()) as conn:
        n, erros = validar(conn, sys.argv[1])
    print(f"{sys.argv[1]}: {n} linhas, {len(erros)} problemas")
    from collections import Counter
    for (col, prob), k in Counter((e[1], e[2]) for e in erros).most_common():
        print(f"  {k:>5}  {col:20} {prob}")
