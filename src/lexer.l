%{
#include <stdio.h>
%}

%%

[0-9]+      { printf("INTEGER: %s\n", yytext); }
[a-zA-Z_][a-zA-Z0-9_]*   { printf("IDENTIFIER: %s\n", yytext); }
[ \t\n]+    ;
.           { printf("UNKNOWN: %s\n", yytext); }

%%

int yywrap() {
    return 1;
}