%option noyywrap

%{
#include <stdio.h>
%}

digit   [0-9]
id      [a-zA-Z_][a-zA-Z0-9_]*
delim   [ \t\n]

%%

"struct"    { printf("%s -> STRUCT\n", yytext); }
"int"       { printf("%s -> INT\n", yytext); }
"float"     { printf("%s -> FLOAT\n", yytext); }
"{"         { printf("%s -> LB\n", yytext); }
"}"         { printf("%s -> RB\n", yytext); }
";"         { printf("%s -> SEMI\n", yytext); }
"."         { printf("%s -> DOT\n", yytext); }

{digit}+    { printf("%s -> NUM\n", yytext); }
{id}        { printf("%s -> ID\n", yytext); }
{delim}+    { /* skip whitespace */ }

.           { printf("%s -> UNKNOWN\n", yytext); }

%%

int main() {
    yylex();
    return 0;
}
