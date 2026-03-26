%{
#include "parser.tab.h"
#include <cstdio>
#include <cstring>
#include <cstdlib>
%}

%%

"fn"        { return FN; }
"let"       { return LET; }
"return"    { return RETURN; }
"if"        { return IF; }
"else"      { return ELSE; }
"while"     { return WHILE; }
"for"       { return FOR; }
"true"      { yylval.str = strdup(yytext); return BOOL_LIT; }
"false"     { yylval.str = strdup(yytext); return BOOL_LIT; }

"i32"       { yylval.str = strdup(yytext); return TYPE; }
"f64"       { yylval.str = strdup(yytext); return TYPE; }
"bool"      { yylval.str = strdup(yytext); return TYPE; }
"char"      { yylval.str = strdup(yytext); return TYPE; }
"str"       { yylval.str = strdup(yytext); return TYPE; }

"=="        { return EQ; }
"!="        { return NEQ; }
"<="        { return LE; }
">="        { return GE; }
"<"         { return LT; }
">"         { return GT; }
"&&"        { return AND; }
"||"        { return OR; }
"!"         { return NOT; }
"->"        { return ARROW; }

"+"         { return PLUS; }
"-"         { return MINUS; }
"*"         { return MULT; }
"/"         { return DIV; }

"="         { return ASSIGN; }
":"         { return COLON; }

"("         { return LPAREN; }
")"         { return RPAREN; }
"{"         { return LBRACE; }
"}"         { return RBRACE; }
"["         { return LBRACKET; }
"]"         { return RBRACKET; }
";"         { return SEMICOLON; }
","         { return COMMA; }

[0-9]+\.[0-9]+  {
                yylval.str = strdup(yytext);
                return FLOAT;
            }

[0-9]+      {
                yylval.str = strdup(yytext);
                return INTEGER;
            }

\'([^\'\\]|\\.)\' {
                yylval.str = strdup(yytext);
                return CHAR_LIT;
            }

[a-zA-Z_][a-zA-Z0-9_]*   {
                yylval.str = strdup(yytext);
                return IDENTIFIER;
            }

[ \t\r]+    ;
\n          { yylineno++; }

. {
    fprintf(stderr, "Error léxico en línea %d: símbolo no reconocido '%s'\n", yylineno, yytext);
}

%%

int yywrap() {
    return 1;
}
