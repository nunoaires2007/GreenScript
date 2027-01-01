# Dois < separados são dois tokens válidos, mas uma condição
# só admite um operador relacional.
PROGRAMA EST-AA01 {
    SE (HUMIDADE(2) < < 30) { ABRIR(); }
}
