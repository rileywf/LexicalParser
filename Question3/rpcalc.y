
%{
    #include <stdio.h>
    #include <math.h>
    #include <stdlib.h>
    #define YYSTYPE double
    int yylex(void);
    void yyerror(char const *);
%}

%define api.value.type {double}
%token NUM

%start Input
%%

Input:
  %empty
| Input Line
;

Line:
  '\n'
| Expression '\n' { printf("Result: %f\n", $1); }
;

Expression:
  NUM { $$=$1; }
| Expression Expression '+' { $$=$1+$2; }
| Expression Expression '-' { $$=$1-$2; }
| Expression Expression '*' { $$=$1*$2; }
| Expression Expression '^' { $$ = pow($1, $2); }
| Expression 'n' { $$ = -$1; }
;

%%

#include <ctype.h>

int yylex(void) {
  int c = getchar();
  while(c==' ' || c == '\t')
    c = getchar();
  if(c=='.' || isdigit(c)) {
    ungetc(c, stdin);
    scanf("%lf", &yylval);
    return NUM;
  } else if(c == EOF) {
    return 0;
  } else {
    return c;
  }
}

void yyerror(char const *s) {
  fprintf(stderr, "%s\n", s);
}

int main(void) {
  return yyparse();
}
