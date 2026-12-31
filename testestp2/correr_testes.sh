#!/bin/sh
# Corre cada teste e compara a saída com o ficheiro .esperado.
#   testes/lexico      usa ./ver_tokens   (só o léxico)
#   testes/integracao  usa ./greenscript  (programa completo)

cd "$(dirname "$0")/.." || exit 2
ok=0
falhas=0

correr() {    # $1 = programa   $2 = pasta
    for entrada in testes/"$2"/*.gs; do
        if "$1" "$entrada" | diff "${entrada%.gs}.esperado" - ; then
            echo "OK     $entrada"
            ok=$((ok + 1))
        else
            echo "FALHA  $entrada"
            falhas=$((falhas + 1))
        fi
    done
}

correr ./ver_tokens  lexico
correr ./greenscript integracao

echo "Certos: $ok | Falhas: $falhas"
[ "$falhas" -eq 0 ]
