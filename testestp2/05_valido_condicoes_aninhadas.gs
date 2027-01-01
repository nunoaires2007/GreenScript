# Condicionais dentro de repetições e dentro de outras condicionais.
PROGRAMA EST-AA01 {
    REPETIR(10) {
        # Caso 1: o SENAO está dentro do bloco do primeiro SE,
        # por isso pertence ao segundo SE.
        SE (HUMIDADE(1) < 50) {
            SE (HUMIDADE(2) < 30) {
                REGAR(2,15);
            } SENAO {
                ESPERAR(5);
            }
        }

        # Caso 2: o SENAO vem depois de o bloco do primeiro SE fechar,
        # por isso pertence ao primeiro SE.
        SE (HUMIDADE(1) < 50) {
            SE (HUMIDADE(2) < 30) {
                REGAR(2,15);
            }
        } SENAO {
            ESPERAR(5);
        }

        # Caso 3: cada SE tem o seu SENAO.
        SE (HUMIDADE(1) < 50) {
            SE (HUMIDADE(2) < 30) { ABRIR(); } SENAO { FECHAR(); }
        } SENAO {
            REPETIR(2) { ESPERAR(60); }
        }
    }
}
