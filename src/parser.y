%{
#include <iostream>
#include <cstdlib>
#include <cstdio>

using namespace std;

void yyerror(const char *s);
int yylex();
%}

%token FN LET RETURN
%token IDENTIFIER INTEGER
%token LPAREN RPAREN LBRACE RBRACE SEMICOLON ASSIGN

%%

program:
    function
    ;

function:
    FN IDENTIFIER LPAREN RPAREN block
    ;

block:
    LBRACE stmt_list RBRACE
    ;

stmt_list:
    stmt_list stmt
    |
    ;

stmt:
    let_stmt
    | return_stmt
    ;

let_stmt:
    LET IDENTIFIER ASSIGN INTEGER SEMICOLON
    | LET IDENTIFIER ASSIGN IDENTIFIER SEMICOLON
    ;

return_stmt:
    RETURN SEMICOLON
    ;

%%

void yyerror(const char *s) {
    cerr << "Error sintáctico: " << s << endl;
}