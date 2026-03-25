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
%token PLUS MINUS MULT DIV

%left PLUS MINUS
%left MULT DIV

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
    LET IDENTIFIER ASSIGN expr SEMICOLON
    ;

return_stmt:
    RETURN SEMICOLON
    | RETURN expr SEMICOLON
    ;

expr:
    expr PLUS expr
    | expr MINUS expr
    | expr MULT expr
    | expr DIV expr
    | LPAREN expr RPAREN
    | IDENTIFIER
    | INTEGER
    ;

%%

void yyerror(const char *s) {
    cerr << "Error sintáctico: " << s << endl;
}