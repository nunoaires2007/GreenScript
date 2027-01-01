#!/bin/sh
# Corre todos os testes desta pasta. Uso: sh testes/correr.sh
#
#   nome.gs           entrada
#   nome.esperado     saída esperada de ./greenscript nome.gs
#   nome.expressoes   saída esperada de ./greenscript -e nome.gs (opcional)
#
# Verifica também o código de saída: 0 nos testes "valido", 1 nos restantes.

cd "$(dirname "$0")/.." || exit 2

if [ ! -x ./greenscript ]; then
    echo "Falta o ./greenscript: corre primeiro o make." >&2
    exit 2
fi

tmp=$(mktemp -d) || exit 2
trap 'rm -rf "$tmp"' EXIT
certos=0
falhas=0

# verificar <nome a mostrar> <ficheiro esperado> <código esperado> <argumentos do greenscript...>
verificar() {
    nome=$1; esperado=$2; codigo_esperado=$3
    shift 3
    ./greenscript "$@" > "$tmp/saida" 2>&1
    codigo=$?

    # Sem os \r, o resultado é o mesmo em Windows e em Linux.
    tr -d '\r' < "$tmp/saida" > "$tmp/obtido"
    tr -d '\r' < "$esperado"  > "$tmp/esperado"

    if diff "$tmp/esperado" "$tmp/obtido" > "$tmp/diferencas" &&
       [ "$codigo" -eq "$codigo_esperado" ]; then
        echo "OK     $nome"
        certos=$((certos + 1))
    else
        echo "FALHA  $nome"
        [ "$codigo" -eq "$codigo_esperado" ] ||
            echo "    código de saída: esperado $codigo_esperado, obtido $codigo"
        sed 's/^</    esperado:/; s/^>/    obtido:  /; /^[0-9-]/d' "$tmp/diferencas"
        falhas=$((falhas + 1))
    fi
}

for entrada in testes/*.gs; do
    base=${entrada%.gs}
    case $base in
        *_valido_*) codigo_certo=0 ;;
        *)          codigo_certo=1 ;;
    esac

    verificar "${base#testes/}" "$base.esperado" "$codigo_certo" "$entrada"
    if [ -f "$base.expressoes" ]; then
        verificar "${base#testes/} (-e)" "$base.expressoes" "$codigo_certo" -e "$entrada"
    fi
done

echo "Certos: $certos | Falhas: $falhas"
[ "$falhas" -eq 0 ]
