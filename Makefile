# GreenScript - TP2
#   make          compila o ./greenscript
#   make tokens   compila o ./ver_tokens (mostra só os tokens)
#   make testar   compila tudo e corre os testes
#   make clean    apaga os ficheiros gerados

CC     = gcc
CFLAGS = -Wall -Wextra -O2 -Isrc
FLEX   = flex
BISON  = bison

greenscript: src/parser.tab.c src/lex.yy.c src/main.c src/greenscript.h
	$(CC) $(CFLAGS) -o $@ src/parser.tab.c src/lex.yy.c src/main.c

ver_tokens: src/parser.tab.h src/lex.yy.c src/ver_tokens.c src/greenscript.h
	$(CC) $(CFLAGS) -o $@ src/lex.yy.c src/ver_tokens.c

# O -d gera também o parser.tab.h, com os códigos dos tokens.
src/parser.tab.c: src/parser.y
	$(BISON) -d -o $@ src/parser.y

src/parser.tab.h: src/parser.tab.c ;

src/lex.yy.c: src/scanner.l
	$(FLEX) -o $@ src/scanner.l

tokens: ver_tokens

testar: greenscript ver_tokens
	sh testes/correr_testes.sh

clean:
	rm -f greenscript ver_tokens src/lex.yy.c src/parser.tab.c src/parser.tab.h

.PHONY: tokens testar clean
