# SE com e sem SENAO, com os seis operadores relacionais.
PROGRAMA EST-AA01 {
    SE (HUMIDADE(1) < 30) { REGAR(1,15); }
    SE (HUMIDADE(2)<=30) { REGAR(2,15); } SENAO { ESPERAR(60); }
    SE (HUMIDADE(3) > 80) { ABRIR(); }
    SE (HUMIDADE(4)>=80) { ABRIR(); } SENAO { FECHAR(); }
    SE (HUMIDADE(5) == 50) { PARAR(); }
    SE (HUMIDADE(6)!=50) { AQUECER(20); } SENAO { PARAR(); }
    SE (HUMIDADE(7)<100-2*10) { ESPERAR(1); }
}
