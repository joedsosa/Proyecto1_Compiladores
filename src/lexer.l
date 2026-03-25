%{
#include <stdio.h>
%}

%%

"let"       { printf("LET\n"); }
"fn"        { printf("FN\n"); }
"if"        { printf("IF\n"); }
"else"      { printf("ELSE\n"); }
"while"     { printf("WHILE\n"); }
"return"    { printf("RETURN\n"); }

"i32"       { printf("TYPE_I32\n"); }
"f64"       { printf("TYPE_F64\n"); }
"bool"      { printf("TYPE_BOOL\n"); }
"char"      { printf("TYPE_CHAR\n"); }
"str"       { printf("TYPE_STR\n"); }

[0-9]+\.[0-9]+      { printf("FLOAT: %s\n", yytext); }
[0-9]+              { printf("INTEGER: %s\n", yytext); }

[a-zA-Z_][a-zA-Z0-9_]*   { printf("IDENTIFIER: %s\n", yytext); }

"=="        { printf("EQ\n"); }
"!="        { printf("NEQ\n"); }
"<="        { printf("LE\n"); }
">="        { printf("GE\n"); }
"&&"        { printf("AND\n"); }
"||"        { printf("OR\n"); }
"="         { printf("ASSIGN\n"); }
"<"         { printf("LT\n"); }
">"         { printf("GT\n"); }
"+"         { printf("PLUS\n"); }
"-"         { printf("MINUS\n"); }
"*"         { printf("MULT\n"); }
"/"         { printf("DIV\n"); }
"!"         { printf("NOT\n"); }

"{"         { printf("LBRACE\n"); }
"}"         { printf("RBRACE\n"); }
"("         { printf("LPAREN\n"); }
")"         { printf("RPAREN\n"); }
","         { printf("COMMA\n"); }
";"         { printf("SEMICOLON\n"); }
":"         { printf("COLON\n"); }

[ \t\n]+    ;
.           { printf("UNKNOWN: %s\n", yytext); }

%%

int yywrap() {
    return 1;
}