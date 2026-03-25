CXX = g++
CXXFLAGS = -std=c++17 -Wall

all:
	@echo "Proyecto inicial listo"

clean:
	rm -f lex.yy.c parser.tab.c parser.tab.h parser.output parser
