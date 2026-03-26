CXX = g++
CXXFLAGS = -std=c++17 -Wall -Iinclude/Crow/include
all: parser server

parser: lex.yy.c parser.tab.c src/main.cpp
	$(CXX) $(CXXFLAGS) parser.tab.c lex.yy.c src/main.cpp -lfl -o parser

server: src/server.cpp
	$(CXX) $(CXXFLAGS) src/server.cpp -pthread -o server

parser.tab.c parser.tab.h: src/parser.y
	bison -d src/parser.y

lex.yy.c: src/lexer.l parser.tab.h
	flex src/lexer.l

clean:
	rm -f parser server lex.yy.c parser.tab.c parser.tab.h parser.output
	rm -f temp/input.rs
