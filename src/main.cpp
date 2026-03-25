#include <iostream>
#include <cstdio>

extern FILE* yyin;
int yyparse();

int main(int argc, char* argv[]) {
    if (argc < 2) {
        std::cerr << "Uso: ./parser <archivo.rs>" << std::endl;
        return 1;
    }

    yyin = fopen(argv[1], "r");
    if (!yyin) {
        std::cerr << "No se pudo abrir el archivo: " << argv[1] << std::endl;
        return 1;
    }

    if (yyparse() == 0) {
        std::cout << "Análisis sintáctico exitoso." << std::endl;
    }

    fclose(yyin);
    return 0;
}