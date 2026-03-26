%{
#include <iostream>
#include <cstdio>
#include <cstdlib>
#include <string>

using namespace std;

void yyerror(const char *s);
int yylex();
extern int yylineno;

static int indent_level = 0;

void print_indent() {
    for (int i = 0; i < indent_level; i++) {
        cout << "  ";
    }
}

void print_node(const string& text) {
    print_indent();
    cout << text << endl;
}
%}

%token FN LET RETURN IF ELSE WHILE
%token IDENTIFIER INTEGER
%token LPAREN RPAREN LBRACE RBRACE SEMICOLON ASSIGN COMMA
%token PLUS MINUS MULT DIV
%token LT GT LE GE EQ NEQ

%left EQ NEQ LT GT LE GE
%left PLUS MINUS
%left MULT DIV

%%

program:
    {
        print_node("Program");
        indent_level++;
    }
    function_list
    {
        indent_level--;
    }
    ;

function_list:
    function_list function
    | function
    ;

function:
    FN IDENTIFIER
    {
        print_node("Function");
        indent_level++;
    }
    LPAREN param_list_opt RPAREN block
    {
        indent_level--;
    }
    ;

param_list_opt:
    param_list
    |
    ;

param_list:
    param
    | param_list COMMA param
    ;

param:
    IDENTIFIER
    {
        print_node("Param");
    }
    ;

block:
    LBRACE
    {
        print_node("Block");
        indent_level++;
    }
    stmt_list
    RBRACE
    {
        indent_level--;
    }
    ;

stmt_list:
    stmt_list stmt
    |
    ;

stmt:
    let_stmt
    | return_stmt
    | if_stmt
    | while_stmt
    | expr_stmt
    | block
    ;

let_stmt:
    LET IDENTIFIER ASSIGN
    {
        print_node("Let");
        indent_level++;
    }
    expr SEMICOLON
    {
        indent_level--;
    }
    ;

return_stmt:
    RETURN SEMICOLON
    {
        print_node("Return");
    }
    | RETURN
    {
        print_node("Return");
        indent_level++;
    }
    expr SEMICOLON
    {
        indent_level--;
    }
    ;

if_stmt:
    IF
    {
        print_node("If");
        indent_level++;
    }
    LPAREN expr RPAREN block
    {
        indent_level--;
    }
    | IF
    {
        print_node("IfElse");
        indent_level++;
    }
    LPAREN expr RPAREN block ELSE block
    {
        indent_level--;
    }
    ;

while_stmt:
    WHILE
    {
        print_node("While");
        indent_level++;
    }
    LPAREN expr RPAREN block
    {
        indent_level--;
    }
    ;

expr_stmt:
    expr SEMICOLON
    {
        print_node("ExprStmt");
    }
    ;

expr:
    expr PLUS expr
    {
        print_node("Add");
    }
    | expr MINUS expr
    {
        print_node("Sub");
    }
    | expr MULT expr
    {
        print_node("Mul");
    }
    | expr DIV expr
    {
        print_node("Div");
    }
    | expr LT expr
    {
        print_node("LessThan");
    }
    | expr GT expr
    {
        print_node("GreaterThan");
    }
    | expr LE expr
    {
        print_node("LessEqual");
    }
    | expr GE expr
    {
        print_node("GreaterEqual");
    }
    | expr EQ expr
    {
        print_node("Equal");
    }
    | expr NEQ expr
    {
        print_node("NotEqual");
    }
    | LPAREN expr RPAREN
    {
        print_node("GroupedExpr");
    }
    | IDENTIFIER
    {
        print_node("Identifier");
    }
    | INTEGER
    {
        print_node("Integer");
    }
    | function_call
    ;

function_call:
    IDENTIFIER
    {
        print_node("FunctionCall");
        indent_level++;
    }
    LPAREN arg_list_opt RPAREN
    {
        indent_level--;
    }
    ;

arg_list_opt:
    arg_list
    |
    ;

arg_list:
    expr
    | arg_list COMMA expr
    ;

%%

void yyerror(const char *s) {
    cerr << "Error sintáctico en línea " << yylineno << ": " << s << endl;
}