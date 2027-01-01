# Repetições dentro de repetições, com três níveis.
PROGRAMA EST-AA01 {
    LIGAR(EST-AA01);
    REPETIR(3) {
        ABRIR();
        REPETIR(2+1) {
            REGAR(1, 10);
            REPETIR(2) { ESPERAR(5); }
        }
        FECHAR();
    }
    DESLIGAR();
}
