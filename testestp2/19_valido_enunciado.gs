# Exemplo da secção 2 do enunciado
PROGRAMA EST-AA01 {
 LIGAR(EST-AA01);
 AQUECER(20 + 4);
 ABRIR();
 ESPERAR(60);
 FECHAR();
 REPETIR(10) {
 SE (HUMIDADE(2) < 30) {
 REGAR(2,15);
 } SENAO {
 ESPERAR(5);
 }
 ESPERAR(60);
 }
 PARAR();
 DESLIGAR();
}
