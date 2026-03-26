%{
#include <iostream>
#include <cstdio>
#include <cstdlib>
#include <cstring>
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

%union {
    char* str;
}

%token FN LET RETURN IF ELSE WHILE FOR
%token <str> IDENTIFIER INTEGER FLOAT BOOL_LIT CHAR_LIT TYPE
%token LPAREN RPAREN LBRACE RBRACE LBRACKET RBRACKET
%token SEMICOLON ASSIGN COMMA COLON ARROW
%token PLUS MINUS MULT DIV
%token LT GT LE GE EQ NEQ
%token AND OR NOT

%type <str> expr function_call type_ann

%right NOT
%left OR
%left AND
%left EQ NEQ
%left LT GT LE GE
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
        print_node(string("Function: ") + $2);
        indent_level++;
        free($2);
    }
    LPAREN param_list_opt RPAREN return_type_opt block
    {
        indent_level--;
    }
    ;

return_type_opt:
    ARROW TYPE
    {
        print_node(string("ReturnType: ") + $2);
        free($2);
    }
    |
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
    IDENTIFIER COLON TYPE
    {
        print_node(string("Param: ") + $1 + " : " + $3);
        free($1);
        free($3);
    }
    | IDENTIFIER
    {
        print_node(string("Param: ") + $1);
        free($1);
    }
    ;

type_ann:
    COLON TYPE
    {
        $$ = $2;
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
        print_node(string("Let: ") + $2);
        indent_level++;
        free($2);
    }
    expr SEMICOLON
    {
        indent_level--;
        free($5);
    }
    | LET IDENTIFIER type_ann ASSIGN
    {
        print_node(string("Let: ") + $2 + " : " + $3);
        indent_level++;
        free($2);
        free($3);
    }
    expr SEMICOLON
    {
        indent_level--;
        free($6);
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
        free($3);
    }
    ;

if_stmt:
    IF LPAREN expr RPAREN block %prec IFX
    {
        print_node("If");
        free($3);
    }
    | IF LPAREN expr RPAREN block ELSE block
    {
        print_node("IfElse");
        free($3);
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
        free($4);
        indent_level--;
    }
    ;

expr_stmt:
    expr SEMICOLON
    {
        print_node("ExprStmt");
        free($1);
    }
    ;

expr:
    expr PLUS expr
    {
        print_node("Add");
        $$ = strdup("add");
        free($1); free($3);
    }
    | expr MINUS expr
    {
        print_node("Sub");
        $$ = strdup("sub");
        free($1); free($3);
    }
    | expr MULT expr
    {
        print_node("Mul");
        $$ = strdup("mul");
        free($1); free($3);
    }
    | expr DIV expr
    {
        print_node("Div");
        $$ = strdup("div");
        free($1); free($3);
    }
    | expr LT expr
    {
        print_node("LessThan");
        $$ = strdup("lt");
        free($1); free($3);
    }
    | expr GT expr
    {
        print_node("GreaterThan");
        $$ = strdup("gt");
        free($1); free($3);
    }
    | expr LE expr
    {
        print_node("LessEqual");
        $$ = strdup("le");
        free($1); free($3);
    }
    | expr GE expr
    {
        print_node("GreaterEqual");
        $$ = strdup("ge");
        free($1); free($3);
    }
    | expr EQ expr
    {
        print_node("Equal");
        $$ = strdup("eq");
        free($1); free($3);
    }
    | expr NEQ expr
    {
        print_node("NotEqual");
        $$ = strdup("neq");
        free($1); free($3);
    }
    | expr AND expr
    {
        print_node("And");
        $$ = strdup("and");
        free($1); free($3);
    }
    | expr OR expr
    {
        print_node("Or");
        $$ = strdup("or");
        free($1); free($3);
    }
    | NOT expr
    {
        print_node("Not");
        $$ = strdup("not");
        free($2);
    }
    | LPAREN expr RPAREN
    {
        print_node("GroupedExpr");
        $$ = $2;
    }
    | IDENTIFIER
    {
        print_node(string("Identifier: ") + $1);
        $$ = $1;
    }
    | INTEGER
    {
        print_node(string("Integer: ") + $1);
        $$ = $1;
    }
    | FLOAT
    {
        print_node(string("Float: ") + $1);
        $$ = $1;
    }
    | BOOL_LIT
    {
        print_node(string("Bool: ") + $1);
        $$ = $1;
    }
    | CHAR_LIT
    {
        print_node(string("Char: ") + $1);
        $$ = $1;
    }
    | function_call
    {
        $$ = $1;
    }
    ;

function_call:
    IDENTIFIER
    {
        print_node(string("FunctionCall: ") + $1);
        indent_level++;
        free($1);
    }
    LPAREN arg_list_opt RPAREN
    {
        indent_level--;
        $$ = strdup("call");
    }
    ;

arg_list_opt:
    arg_list
    |
    ;

arg_list:
    expr
    {
        free($1);
    }
    | arg_list COMMA expr
    {
        free($3);
    }
    ;

%%

void yyerror(const char *s) {
    cerr << "Error sintáctico en línea " << yylineno << ": " << s << endl;
}
