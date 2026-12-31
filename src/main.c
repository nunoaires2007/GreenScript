/*
 * GreenScript - programa principal (TP2).
 * Uso: ./greenscript <ficheiro.gs>
 * Código de saída: 0 = válido, 1 = inválido, 2 = erro de utilização.
 */
#include <stdio.h>
#include "greenscript.h"

int main(int argc, char *argv[])
{
    int resultado;

    if (argc != 2) {
        fprintf(stderr, "Uso: %s <ficheiro.gs>\n", argv[0]);
        return 2;
    }

    yyin = fopen(argv[1], "rb");
    if (!yyin) {
        perror(argv[1]);
        return 2;
    }

    /* O yyparse chama o yylex sempre que precisa de um token. */
    resultado = yyparse();

    /* O parser para no primeiro erro. Lê-se o resto do ficheiro só para
     * mostrar os erros lexicais que ainda faltam. */
    if (resultado != 0)
        while (yylex() != 0)
            ;

    fclose(yyin);

    if (resultado == 0 && erros_lexicos == 0 && erros_sintaticos == 0) {
        printf("Análise concluída: ficheiro lexical e sintaticamente válido\n");
        return 0;
    }

    printf("Ficheiro inválido\n");
    return 1;
}
