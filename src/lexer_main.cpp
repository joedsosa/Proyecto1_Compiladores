#include <iostream>
#include <cstdio>
#include <cstring>
#include "parser.tab.h"

// yylval lo define normalmente Bison; aquí lo definimos nosotros
// porque el binario lexer no enlaza con parser.tab.c
YYSTYPE yylval;

extern FILE* yyin;
extern char* yytext;
extern int yylineno;
int yylex();

const char* token_name(int tok) {
    switch (tok) {
        case FN:         return "FN";
        case LET:        return "LET";
        case RETURN:     return "RETURN";
        case IF:         return "IF";
        case ELSE:       return "ELSE";
        case WHILE:      return "WHILE";
        case FOR:        return "FOR";
        case TYPE:       return "TYPE";
        case BOOL_LIT:   return "BOOL_LIT";
        case IDENTIFIER: return "IDENTIFIER";
        case INTEGER:    return "INTEGER";
        case FLOAT:      return "FLOAT";
        case CHAR_LIT:   return "CHAR_LIT";
        case PLUS:       return "PLUS";
        case MINUS:      return "MINUS";
        case MULT:       return "MULT";
        case DIV:        return "DIV";
        case ASSIGN:     return "ASSIGN";
        case EQ:         return "EQ";
        case NEQ:        return "NEQ";
        case LT:         return "LT";
        case GT:         return "GT";
        case LE:         return "LE";
        case GE:         return "GE";
        case AND:        return "AND";
        case OR:         return "OR";
        case NOT:        return "NOT";
        case ARROW:      return "ARROW";
        case COLON:      return "COLON";
        case LPAREN:     return "LPAREN";
        case RPAREN:     return "RPAREN";
        case LBRACE:     return "LBRACE";
        case RBRACE:     return "RBRACE";
        case LBRACKET:   return "LBRACKET";
        case RBRACKET:   return "RBRACKET";
        case SEMICOLON:  return "SEMICOLON";
        case COMMA:      return "COMMA";
        default:         return "UNKNOWN";
    }
}

int main(int argc, char* argv[]) {
    if (argc >= 2) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            std::cerr << "No se pudo abrir: " << argv[1] << std::endl;
            return 1;
        }
    }

    int tok;
    int count = 0;
    std::cout << "LÍNEA  TOKEN            VALOR" << std::endl;
    std::cout << "-----  ---------------  -----" << std::endl;

    while ((tok = yylex()) != 0) {
        printf("%-6d %-16s %s\n", yylineno, token_name(tok), yytext);
        count++;
    }

    if (argc >= 2) fclose(yyin);

    std::cout << "\nTotal de tokens: " << count << std::endl;
    return 0;
}