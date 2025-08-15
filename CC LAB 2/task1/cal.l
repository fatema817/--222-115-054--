%option noyywrap

%{
#include <stdio.h>
%}

digit   [0-9]
id      [a-zA-Z_][a-zA-Z0-9_]*
delim   [ \t\n]

%%

"if"        { printf("%s -> IF\n", yytext); }
"else"      { printf("%s -> ELSE\n", yytext); }
"int"       { printf("%s -> INT\n", yytext); }
"float"     { printf("%s -> FLOAT\n", yytext); }
"while"     { printf("%s -> WHILE\n", yytext); }
"for"       { printf("%s -> FOR\n", yytext); }
"("         { printf("%s -> LP\n", yytext); }
")"         { printf("%s -> RP\n", yytext); }
"{"         { printf("%s -> LB\n", yytext); }
"}"         { printf("%s -> RB\n", yytext); }
"="         { printf("%s -> ASSIGN\n", yytext); }
";"         { printf("%s -> SEMI\n", yytext); }
"+"         { printf("%s -> ADD\n", yytext); }
"-"         { printf("%s -> SUB\n", yytext); }
">"         { printf("%s -> GT\n", yytext); }
"<"         { printf("%s -> LT\n", yytext); }
"["         { printf("%s -> LSB\n", yytext); }
"]"         { printf("%s -> RSB\n", yytext); }

{digit}+    { printf("%s -> NUM\n", yytext); }
{id}        { printf("%s -> ID\n", yytext); }
{delim}+    { /* skip whitespace */ }

.           { printf("%s -> UNKNOWN\n", yytext); }

%%

int main() {
    yylex();
    return 0;
}
