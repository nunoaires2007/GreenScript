# Expressões nos argumentos dos comandos e espera.
# Com a opção -e vê-se a precedência e a associatividade.
PROGRAMA EST-AB07 {
    LIGAR(EST-AB07);
    AQUECER(24);
    AQUECER(10-2);
    AQUECER(8-3-1);
    AQUECER(2+3*4);
    AQUECER(2*3+4);
    AQUECER((2+3)*4);
    AQUECER(8-(3-1));
    ESPERAR(2*3*4);
    ESPERAR(10 - 2*3 - 1);
    ESPERAR(((7)));
    REGAR(1+1, 5*3);
    DESLIGAR();
}
