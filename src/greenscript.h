#ifndef GREENSCRIPT_H
#define GREENSCRIPT_H

#include <stdio.h>

/* Definidos pelo FLEX (scanner.l) */
extern FILE *yyin;             /* ficheiro a analisar                   */
extern int   yylineno;         /* linha atual, começa em 1              */
extern char *yytext;           /* lexema do último token lido           */
extern int   erros_lexicos;
int yylex(void);               /* devolve o próximo token; 0 no fim     */

/* Definidos pelo BISON (parser.y) */
extern int   erros_sintaticos;
int  yyparse(void);            /* devolve 0 se aceitou todo o ficheiro  */
void yyerror(const char *mensagem);

#endif
