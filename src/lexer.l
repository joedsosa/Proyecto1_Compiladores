%{
#include "parser.tab.h"
#include <cstdio>
%}

%%

"fn"        { return FN; }
"let"       { return LET; }
"return"    { return RETURN; }

[0-9]+      { return INTEGER; }
[a-zA-Z_][a-zA-Z0-9_]*   { return IDENTIFIER; }

"("         { return LPAREN; }
")"         { return RPAREN; }
"{"         { return LBRACE; }
"}"         { return RBRACE; }
";"         { return SEMICOLON; }
"="         { return ASSIGN; }

"+"         { return PLUS; }
"-"         { return MINUS; }
"*"         { return MULT; }
"/"         { return DIV; }

[ \t\r\n]+  ;
.           { return yytext[0]; }

%%

int yywrap() {
    return 1;
}