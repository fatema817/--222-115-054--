%option noyywrap

%{
#include <stdio.h>
%}

digit   [0-9]
id      [a-zA-Z_][a-zA-Z0-9_]*
delim   [ \t\n]

%%

"while"     { printf("%s -> WHILE\n", yytext); }
"int"       { printf("%s -> INT\n", yytext); }
"("         { printf("%s -> LP\n", yytext); }
")"         { printf("%s -> RP\n", yytext); }
"{"         { printf("%s -> LB\n", yytext); }
"}"         { printf("%s -> RB\n", yytext); }
"<"         { printf("%s -> LT\n", yytext); }
"="         { printf("%s -> ASSIGN\n", yytext); }
";"         { printf("%s -> SEMI\n", yytext); }
"++"        { printf("%s -> INC\n", yytext); }

{digit}+    { printf("%s -> NUM\n", yytext); }
{id}        { printf("%s -> ID\n", yytext); }
{delim}+    { /* skip whitespace */ }

.           { printf("%s -> UNKNOWN\n", yytext); }

%%

int main() {
    yylex();
    return 0;
}
