# GreenScript - TP2
#   make          compila o ./greenscript
#   make testar   compila e corre os testes
#   make clean    apaga os ficheiros gerados

CC     = gcc
CFLAGS = -Wall -Wextra -O2 -Isrc
FLEX   = flex
BISON  = bison

greenscript: src/parser.tab.c src/lex.yy.c src/main.c src/greenscript.h
	$(CC) $(CFLAGS) -o $@ src/parser.tab.c src/lex.yy.c src/main.c

# O -d gera também o parser.tab.h, com os códigos dos tokens.
src/parser.tab.c: src/parser.y
	$(BISON) -d -o $@ src/parser.y

src/lex.yy.c: src/scanner.l
	$(FLEX) -o $@ src/scanner.l

testar: greenscript
	sh testes/correr.sh

clean:
	rm -f greenscript src/lex.yy.c src/parser.tab.c src/parser.tab.h

.PHONY: testar clean
