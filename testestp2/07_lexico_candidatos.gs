# Sequências malformadas: um único erro em cada uma.
PROGRAMA EST-AA01 {
    LIGAR(EST-AA001);
    LIGAR(EST-ab01);
    AQUECER(012);
    AQUECER(10-007);
    ESPERAR(12abc);
    LIGARX();
    ligar(EST-A101);
}
