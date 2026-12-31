## GreenScript - Analisador lexical e sintático

**Trabalho Prático 2 · Compiladores · Licenciatura em Engenharia Informática · UTAD**

| Grupo | |
| --- | --- |
| Nuno Aires | n.º 2025164088 |
| Afonso Martins | n.º 2025163917 |
| Afonso Salgado | n.º 2025167316 |

O programa lê um ficheiro GreenScript, faz a análise lexical (FLEX) e sintática
(BISON) e indica se o ficheiro é válido.

## Ferramentas

| Ferramenta | Versão testada |
| --- | --- |
| FLEX | 2.6.4 |
| GNU BISON | 3.8.2 |
| gcc | 13.3.0 |
| GNU Make | 4.3 |

Testado em Ubuntu 24.04. Para instalar em Debian ou Ubuntu:

```bash
sudo apt install flex bison gcc make
```

## Compilação

```bash
make
```

Sem o `make`, os comandos equivalentes são:

```bash
bison -d -o src/parser.tab.c src/parser.y
flex -o src/lex.yy.c src/scanner.l
gcc -Wall -Wextra -O2 -Isrc -o greenscript src/parser.tab.c src/lex.yy.c src/main.c
```

O BISON gera o `parser.tab.h`, com os códigos dos tokens que o analisador
lexical usa. Tem de correr antes do `gcc`.

`make clean` apaga os ficheiros gerados.

## Execução

```bash
./greenscript <ficheiro.gs>
```

| Situação | Saída | Código de saída |
| --- | --- | --- |
| ficheiro válido | `Análise concluída: ficheiro lexical e sintaticamente válido` | 0 |
| ficheiro com erros | diagnósticos e `Ficheiro inválido` | 1 |
| falta o argumento ou o ficheiro não abre | mensagem em `stderr` | 2 |

Formato dos diagnósticos:

```
Erro lexical na linha 4: '012' (sequência inválida)
Erro sintático na linha 5: '15' inesperado
Erro sintático na linha 9: fim de ficheiro inesperado
```

A análise sintática termina no primeiro erro. Depois disso, o resto do ficheiro
é lido apenas para mostrar os erros lexicais que faltam.

## Ver só os tokens

```bash
make tokens
./ver_tokens testes/lexico/01_hifen.gs
```

Mostra a linha, a categoria e o lexema de cada token, sem usar o parser.

## Testes

```bash
make testar
```

Compara a saída de cada `.gs` com o `.esperado` do mesmo nome.

| Pasta | Programa | O que testa |
| --- | --- | --- |
| `testes/lexico` | `ver_tokens` | tokens e erros lexicais |
| `testes/integracao` | `greenscript` | programa completo |

## Estrutura

```
Makefile
README.md
src/scanner.l       analisador lexical (FLEX)
src/parser.y        gramática (BISON)
src/main.c          programa principal
src/greenscript.h   declarações partilhadas
src/ver_tokens.c    programa auxiliar que mostra os tokens
testes/             testes e resultados esperados
```

## Fontes

- Enunciado do Trabalho Prático 2 de Compiladores (UTAD).
- `scanner.l` do Trabalho Prático 1 do grupo, adaptado.
- Manuais do FLEX e do GNU BISON.
- Assistência de IA: a adaptação do analisador lexical, a integração com o
  BISON, o programa principal, o Makefile, os testes e este README foram
  gerados com o Claude (Anthropic).
