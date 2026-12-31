/*
 * GreenScript - Analisador sintático (TP2 Compiladores, UTAD)
 *
 * Símbolo inicial: ficheiro.
 * A precedência e a associatividade estão nas próprias regras, em três
 * camadas (expr / termo / fator). Não há %left, %prec nem %expect.
 */
%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "greenscript.h"

int erros_sintaticos = 0;

/* Opção -e: o main.c põe esta variável a 1 para mostrar as expressões. */
int mostrar_expressoes = 0;

static char *copiar(const char *texto);
static char *binaria(char *esq, char op, char *dir);
static void  mostrar(const char *expressao);
%}

/* O valor de uma expressão é o seu texto com parênteses explícitos. */
%union {
    char *texto;
}
%type <texto> expr termo fator

/* Liberta os textos que ficarem na pilha quando há um erro. */
%destructor { free($$); } <texto>

%token PROGRAMA LIGAR DESLIGAR ABRIR FECHAR AQUECER PARAR REGAR ESPERAR
%token SE SENAO HUMIDADE REPETIR
%token ID_ESTUFA INTEIRO
%token ABRE_PAR FECHA_PAR ABRE_CHAVETA FECHA_CHAVETA VIRGULA PONTO_VIRG
%token MENOR MENOR_IGUAL MAIOR MAIOR_IGUAL IGUAL_IGUAL DIFERENTE
%token MAIS MENOS VEZES

/* Devolvido pelo léxico num erro lexical. Não aparece em nenhuma regra. */
%token ERRO_LEXICO

%start ficheiro

%%

/* ---------- Estrutura do ficheiro ---------- */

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
    : comando PONTO_VIRG
    | repeticao
    | condicional
    ;

/* ---------- Comandos simples ---------- */

comando
    : LIGAR ABRE_PAR ID_ESTUFA FECHA_PAR
    | DESLIGAR ABRE_PAR FECHA_PAR
    | ABRIR ABRE_PAR FECHA_PAR
    | FECHAR ABRE_PAR FECHA_PAR
    | PARAR ABRE_PAR FECHA_PAR
    | AQUECER ABRE_PAR expr FECHA_PAR             { mostrar($3); free($3); }
    | REGAR ABRE_PAR expr VIRGULA expr FECHA_PAR  { mostrar($3); free($3);
                                                    mostrar($5); free($5); }
    | ESPERAR ABRE_PAR expr FECHA_PAR             { mostrar($3); free($3); }
    ;

/* ---------- Repetição e condicional ---------- */

/* A ação a meio mostra esta expressão antes das que estão no bloco. */
repeticao
    : REPETIR ABRE_PAR expr FECHA_PAR { mostrar($3); } bloco  { free($3); }
    ;

condicional
    : SE ABRE_PAR condicao FECHA_PAR bloco
    | SE ABRE_PAR condicao FECHA_PAR bloco SENAO bloco
    ;

condicao
    : HUMIDADE ABRE_PAR INTEIRO FECHA_PAR op_rel expr  { mostrar($6); free($6); }
    ;

op_rel
    : MENOR | MENOR_IGUAL | MAIOR | MAIOR_IGUAL | IGUAL_IGUAL | DIFERENTE
    ;

/* ---------- Expressões ----------
 * Precedência: o * está numa camada mais funda (termo) do que + e - (expr).
 * Associatividade à esquerda: as regras são recursivas à esquerda. */

expr
    : expr MAIS termo           { $$ = binaria($1, '+', $3); }
    | expr MENOS termo          { $$ = binaria($1, '-', $3); }
    | termo
    ;

termo
    : termo VEZES fator         { $$ = binaria($1, '*', $3); }
    | fator
    ;

/* Depois de INTEIRO só há uma redução possível, por isso o BISON reduz sem
 * pedir outro token e o yytext ainda é o lexema deste inteiro. */
fator
    : INTEIRO                   { $$ = copiar(yytext); }
    | ABRE_PAR expr FECHA_PAR   { $$ = $2; }
    ;

%%

static void sem_memoria(void)
{
    fprintf(stderr, "Memória insuficiente\n");
    exit(2);
}

static char *copiar(const char *texto)
{
    char *copia = strdup(texto);

    if (copia == NULL)
        sem_memoria();
    return copia;
}

/* Constrói "(esq op dir)" e liberta os dois operandos. */
static char *binaria(char *esq, char op, char *dir)
{
    size_t tamanho = strlen(esq) + strlen(dir) + 4;   /* ( op ) e '\0' */
    char  *texto   = malloc(tamanho);

    if (texto == NULL)
        sem_memoria();
    snprintf(texto, tamanho, "(%s%c%s)", esq, op, dir);
    free(esq);
    free(dir);
    return texto;
}

/* Mostra uma expressão completa, mas só com a opção -e. */
static void mostrar(const char *expressao)
{
    if (mostrar_expressoes)
        printf("Expressão na linha %d: %s\n", yylineno, expressao);
}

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
