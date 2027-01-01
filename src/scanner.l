/*
 * GreenScript - Analisador lexical (TP2 Compiladores, UTAD)
 * Adaptado do scanner.l do TP1. As alterações estão marcadas com "TP2:".
 *
 * O FLEX escolhe sempre o MAIOR lexema; em caso de empate, a regra
 * escrita primeiro. Por isso as regras específicas vêm ANTES das regras
 * de erro (CAND_ESTUFA e CANDIDATO): se a sequência for válida, há empate
 * e ganha a específica; se não for, a de erro é maior e dá UM único erro.
 *
 * Cada token é devolvido ao parser com return. Os separadores e os
 * comentários não têm return, por isso o parser nunca os vê.
 */
%option noyywrap nounput noinput
%option yylineno

%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "greenscript.h"
#include "parser.tab.h"    /* TP2: códigos dos tokens, gerados pelo BISON */

int erros_lexicos = 0;

/* Mostra e conta um erro lexical; devolve sempre ERRO_LEXICO. */
static int erro(const char *motivo);
%}

/* ---------- Definições ---------- */
DIGITO      [0-9]
MAIUSC      [A-Z]
/* Inteiro: 0 ou 1-9 seguido de algarismos (sem sinal, ponto, zeros à esq.) */
INTEIRO     0|[1-9][0-9]*
/* Estufa: EST- + 2 maiúsculas + exatamente 2 algarismos */
ID_ESTUFA   EST-{MAIUSC}{MAIUSC}{DIGITO}{DIGITO}
/* TP2: candidato a estufa: EST- + sequência máxima de letras, algarismos e _ */
CAND_ESTUFA EST-[A-Za-z0-9_]*
/* TP2: restantes candidatos: o hífen saiu desta lista (é o operador MENOS) */
CANDIDATO   [A-Za-z0-9_]+
/* TP2: um carácter UTF-8 não ASCII (ç, €, ...) ocupa 2 a 4 bytes */
UTF8        [\xC2-\xDF][\x80-\xBF]|[\xE0-\xEF][\x80-\xBF]{2}|[\xF0-\xF4][\x80-\xBF]{3}

%%

 /* ---------- Separadores e comentários (ignorados) ---------- */
\r?\n                   { /* LF e CRLF = uma mudança de linha; o FLEX atualiza yylineno */ }
[ \t\r]+                { /* espaços, tabulações, CR isolado */ }
#[^\n]*                 { /* comentário: até ao fim da linha (qualquer UTF-8) */ }

 /* ---------- Palavras reservadas (antes do candidato genérico) ---------- */
PROGRAMA                { return PROGRAMA; }   /* TP2 */
LIGAR                   { return LIGAR; }
DESLIGAR                { return DESLIGAR; }
ABRIR                   { return ABRIR; }
FECHAR                  { return FECHAR; }
AQUECER                 { return AQUECER; }
PARAR                   { return PARAR; }
REGAR                   { return REGAR; }
ESPERAR                 { return ESPERAR; }
SE                      { return SE; }
SENAO                   { return SENAO; }
HUMIDADE                { return HUMIDADE; }
REPETIR                 { return REPETIR; }

 /* ---------- Identificador de estufa e inteiro ---------- */
{ID_ESTUFA}             { return ID_ESTUFA; }
{INTEIRO}               { /* TP2: o parser recebe o texto do inteiro em yylval e liberta-o */
                          yylval.texto = strdup(yytext);
                          if (yylval.texto == NULL) {
                              fprintf(stderr, "Memória insuficiente\n");
                              exit(2);
                          }
                          return INTEIRO; }

 /* ---------- Delimitadores ---------- */
"("                     { return ABRE_PAR; }
")"                     { return FECHA_PAR; }
"{"                     { return ABRE_CHAVETA; }
"}"                     { return FECHA_CHAVETA; }
","                     { return VIRGULA; }
";"                     { return PONTO_VIRG; }

 /* ---------- Operadores relacionais (reconhecimento mais longo) ---------- */
"<="                    { return MENOR_IGUAL; }
">="                    { return MAIOR_IGUAL; }
"=="                    { return IGUAL_IGUAL; }
"!="                    { return DIFERENTE; }
"<"                     { return MENOR; }
">"                     { return MAIOR; }

 /* ---------- TP2: operadores aritméticos ---------- */
"+"                     { return MAIS; }
"-"                     { return MENOS; }
"*"                     { return VEZES; }

 /* ---------- Erros lexicais ---------- */
{CAND_ESTUFA}           { return erro("identificador de estufa malformado"); } /* EST-AA001, EST-A101 */
{CANDIDATO}             { return erro("sequência inválida"); }        /* LIGARX, ligar, 012, 12abc */
{UTF8}                  { return erro("carácter não reconhecido"); }  /* um erro por carácter */
.                       { return erro("carácter não reconhecido"); }  /* = ! @ ... */

%%

static int erro(const char *motivo)
{
    printf("Erro lexical na linha %d: '%s' (%s)\n", yylineno, yytext, motivo);
    erros_lexicos++;
    return ERRO_LEXICO;
}
