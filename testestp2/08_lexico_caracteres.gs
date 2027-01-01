# Caracteres desconhecidos, incluindo = e ! isolados.
PROGRAMA EST-AA01 {
    SE (HUMIDADE(2) = 30) { ABRIR(); }
    SE (HUMIDADE(2) ! 30) { ABRIR(); }
    SE (HUMIDADE(2) <== 30) { ABRIR(); }
    AQUECER(20/2);
    ESPERAR(60)@;
    ABRIR(); € # dentro do comentário não há erros: @ = !
}
