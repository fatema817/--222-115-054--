%option noyywrap

%{
#include <stdio.h>
%}

digit   [0-9]
id      [a-zA-Z_][a-zA-Z0-9_]*
delim   [ \t\n]

%%

"switch"    { printf("%s -> SWITCH\n", yytext); }
"case"      { printf("%s -> CASE\n", yytext); }
"break"     { printf("%s -> BREAK\n", yytext); }
"int"       { printf("%s -> INT\n", yytext); }
"*"         { printf("%s -> MUL\n", yytext); }
"&"         { printf("%s -> ADDR\n", yytext); }
":"         { printf("%s -> COLON\n", yytext); }
";"         { printf("%s -> SEMI\n", yytext); }
"{"         { printf("%s -> LB\n", yytext); }
"}"         { printf("%s -> RB\n", yytext); }

{digit}+    { printf("%s -> NUM\n", yytext); }
{id}        { printf("%s -> ID\n", yytext); }
{delim}+    { /* skip whitespace */ }

.           { printf("%s -> UNKNOWN\n", yytext); }

%%

int main() {
    yylex();
    return 0;
}
