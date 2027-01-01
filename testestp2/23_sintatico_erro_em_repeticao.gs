# Falta o ; na linha 6, dentro de uma repetição interior.
# O erro é assinalado na chaveta da linha 7.
PROGRAMA EST-AA01 {
    REPETIR(3) {
        REPETIR(2) {
            ESPERAR(10)
        }
        ABRIR();
    }
}
