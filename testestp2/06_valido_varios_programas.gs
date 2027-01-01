# Vários programas no mesmo ficheiro, com separadores variados.

PROGRAMA	EST-AA01	{
	LIGAR ( EST-AA01 ) ;


	DESLIGAR(
	) ;
}
# Este programa tem linhas terminadas em CRLF: @ 012 = !
PROGRAMA EST-BB02 {
    ABRIR(); # comentário depois de um comando
    #
    FECHAR();
}
PROGRAMA EST-CC03{REPETIR(2){ESPERAR(60);}PARAR();}PROGRAMA EST-DD04{DESLIGAR();}
# comentário no fim, sem mudança de linha