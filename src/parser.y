/*
 * GreenScript - Analisador sintático (TP2 Compiladores, UTAD)
 *
 * VERSÃO DE TRABALHO: segue as regras do enunciado e serve para testar a
 * ligação com o scanner.l. A gramática final é da responsabilidade da
 * Pessoa 2, que pode partir desta ou substituí-la.
 */
%{
#include <stdio.h>
#include "greenscript.h"

int erros_sintaticos = 0;
%}

%token PROGRAMA LIGAR DESLIGAR ABRIR FECHAR AQUECER PARAR REGAR ESPERAR
%token SE SENAO HUMIDADE REPETIR
%token ID_ESTUFA INTEIRO
%token ABRE_PAR FECHA_PAR ABRE_CHAVETA FECHA_CHAVETA VIRGULA PONTO_VIRG
%token MENOR MENOR_IGUAL MAIOR MAIOR_IGUAL IGUAL_IGUAL DIFERENTE
%token MAIS MENOS VEZES

/* Devolvido pelo léxico num erro lexical. Não aparece em nenhuma regra. */
%token ERRO_LEXICO

/* Da menor para a maior precedência; %left = associa à esquerda. */
%left MAIS MENOS
%left VEZES

%start ficheiro

%%

ficheiro
    : programa
    | ficheiro programa
    ;

programa
    : PROGRAMA ID_ESTUFA bloco
    ;

bloco
    : ABRE_CHAVETA instrucoes FECHA_CHAVETA
    ;

instrucoes
    : instrucao
    | instrucoes instrucao
    ;

instrucao
    : LIGAR ABRE_PAR ID_ESTUFA FECHA_PAR PONTO_VIRG
    | DESLIGAR ABRE_PAR FECHA_PAR PONTO_VIRG
    | ABRIR ABRE_PAR FECHA_PAR PONTO_VIRG
    | FECHAR ABRE_PAR FECHA_PAR PONTO_VIRG
    | PARAR ABRE_PAR FECHA_PAR PONTO_VIRG
    | AQUECER ABRE_PAR expressao FECHA_PAR PONTO_VIRG
    | REGAR ABRE_PAR expressao VIRGULA expressao FECHA_PAR PONTO_VIRG
    | ESPERAR ABRE_PAR expressao FECHA_PAR PONTO_VIRG
    | REPETIR ABRE_PAR expressao FECHA_PAR bloco
    | SE ABRE_PAR condicao FECHA_PAR bloco
    | SE ABRE_PAR condicao FECHA_PAR bloco SENAO bloco
    ;

condicao
    : HUMIDADE ABRE_PAR INTEIRO FECHA_PAR op_relacional expressao
    ;

op_relacional
    : MENOR | MENOR_IGUAL | MAIOR | MAIOR_IGUAL | IGUAL_IGUAL | DIFERENTE
    ;

expressao
    : expressao MAIS expressao
    | expressao MENOS expressao
    | expressao VEZES expressao
    | ABRE_PAR expressao FECHA_PAR
    | INTEIRO
    ;

%%

void yyerror(const char *mensagem)
{
    (void) mensagem;

    /* O léxico já mostrou este erro: não repetir como erro sintático. */
    if (yychar == ERRO_LEXICO)
        return;

    erros_sintaticos++;

    if (yychar == 0)
        printf("Erro sintático na linha %d: fim de ficheiro inesperado\n",
               yylineno);
    else
        printf("Erro sintático na linha %d: '%s' inesperado\n",
               yylineno, yytext);
}
