CXX = g++
CC = gcc
CXXFLAGS = -std=c++17 -Wall

all: parser

parser: lex.yy.c parser.tab.c src/main.cpp
	$(CXX) $(CXXFLAGS) parser.tab.c lex.yy.c src/main.cpp -lfl -o parser

parser.tab.c parser.tab.h: src/parser.y
	bison -d src/parser.y

lex.yy.c: src/lexer.l parser.tab.h
	flex src/lexer.l

clean:
	rm -f parser lex.yy.c parser.tab.c parser.tab.h parser.output