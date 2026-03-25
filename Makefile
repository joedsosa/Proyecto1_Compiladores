CXX = g++
CXXFLAGS = -std=c++17 -Wall

all: main

main: src/main.cpp
	$(CXX) $(CXXFLAGS) src/main.cpp -o main

clean:
	rm -f main lex.yy.c parser.tab.c parser.tab.h parser.output parser
