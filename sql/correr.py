"""Corre un archivo .sql contra farmacia.db y muestra el resultado de cada consulta.

Uso:
    python sql/correr.py sql/01_cte.sql

La primera vez crea farmacia.db con los datos de práctica de sql/datos_farmacia.sql.
Para empezar de cero, borra farmacia.db y vuelve a correrlo.
"""
import sqlite3
import sys
from pathlib import Path

CARPETA_SQL = Path(__file__).resolve().parent
BASE = CARPETA_SQL.parent / "farmacia.db"


def imprimir_tabla(columnas, filas):
    """Imprime filas como una tabla de texto alineada."""
    textos = [[("" if v is None else str(v)) for v in fila] for fila in filas]
    anchos = [max([len(c)] + [len(f[i]) for f in textos]) for i, c in enumerate(columnas)]
    print(" | ".join(c.ljust(a) for c, a in zip(columnas, anchos)))
    print("-+-".join("-" * a for a in anchos))
    for fila in textos:
        print(" | ".join(v.ljust(a) for v, a in zip(fila, anchos)))
    print(f"({len(filas)} filas)\n")


def separar_consultas(texto):
    """Divide el archivo en consultas completas (terminan en ;)."""
    consultas, actual = [], ""
    for linea in texto.splitlines(keepends=True):
        actual += linea
        if sqlite3.complete_statement(actual):
            consultas.append(actual)
            actual = ""
    if actual.strip():
        consultas.append(actual)
    return consultas


def main():
    if len(sys.argv) != 2:
        print("Uso: python sql/correr.py sql/archivo.sql")
        sys.exit(1)

    nueva = not BASE.exists()
    con = sqlite3.connect(BASE)
    if nueva:
        con.executescript((CARPETA_SQL / "datos_farmacia.sql").read_text(encoding="utf-8"))
        print("Base farmacia.db creada con los datos de práctica.\n")

    texto = Path(sys.argv[1]).read_text(encoding="utf-8")
    for consulta in separar_consultas(texto):
        try:
            cursor = con.execute(consulta)
        except sqlite3.Error as error:
            print(f"Error de SQL: {error}\n")
            continue
        if cursor.description:  # solo las consultas que devuelven filas
            columnas = [d[0] for d in cursor.description]
            imprimir_tabla(columnas, cursor.fetchall())
    con.close()


if __name__ == "__main__":
    main()
