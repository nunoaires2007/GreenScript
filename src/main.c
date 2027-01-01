/*
 * GreenScript - programa principal (TP2).
 * Uso: ./greenscript [-e] <ficheiro.gs>
 *   -e  mostra cada expressão com parênteses explícitos
 * Código de saída: 0 = válido, 1 = inválido, 2 = erro de utilização.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "greenscript.h"
#include "parser.tab.h"           /* INTEIRO e yylval */

extern int mostrar_expressoes;    /* definida no parser.y */

int main(int argc, char *argv[])
{
    int resultado;
    int token;

    /* Com -e, avança um argumento: argv[1] passa a ser o ficheiro. */
    if (argc == 3 && strcmp(argv[1], "-e") == 0) {
        mostrar_expressoes = 1;
        argc--;
        argv++;
    }

    if (argc != 2) {
        fprintf(stderr, "Uso: %s [-e] <ficheiro.gs>\n", argv[0]);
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
     * mostrar os erros lexicais que ainda faltam. O texto dos inteiros já
     * não chega ao parser, por isso é libertado aqui. */
    if (resultado != 0)
        while ((token = yylex()) != 0)
            if (token == INTEIRO)
                free(yylval.texto);

    fclose(yyin);

    if (resultado == 0 && erros_lexicos == 0 && erros_sintaticos == 0) {
        printf("Análise concluída: ficheiro lexical e sintaticamente válido\n");
        return 0;
    }

    printf("Ficheiro inválido\n");
    return 1;
}
