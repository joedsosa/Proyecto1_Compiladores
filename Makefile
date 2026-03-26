CXX = g++
CXXFLAGS = -std=c++17 -Wall -Iinclude/Crow/include

all: temp parser lexer server

# Crea el directorio temp si no existe
temp:
	mkdir -p temp

# Genera parser.tab.c y parser.tab.h desde parser.y
parser.tab.c parser.tab.h: src/parser.y
	bison -d src/parser.y

# Genera lex.yy.c desde lexer.l (depende de parser.tab.h para los tokens)
lex.yy.c: src/lexer.l parser.tab.h
	flex src/lexer.l

# Binario del parser (analiza sintaxis e imprime AST)
parser: lex.yy.c parser.tab.c src/main.cpp
	$(CXX) $(CXXFLAGS) parser.tab.c lex.yy.c src/main.cpp -lfl -o parser

# Binario del lexer (imprime tokens)
lexer: lex.yy.c parser.tab.h src/lexer_main.cpp
	$(CXX) $(CXXFLAGS) -c lex.yy.c -o lex.yy.o
	$(CXX) $(CXXFLAGS) -I. lex.yy.o src/lexer_main.cpp -lfl -o lexer

# Servidor web Crow
server: src/server.cpp
	$(CXX) $(CXXFLAGS) src/server.cpp -pthread -o server

clean:
	rm -f parser server lexer
	rm -f lex.yy.c lex.yy.o parser.tab.c parser.tab.h parser.output
	rm -f temp/input.rs
