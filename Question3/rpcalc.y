%{
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <ctype.h>
#define YYSTYPE double
int yylex(void);
void yyerror(char const *);
%}

%define api.value.type {double}
%token NUMBER
%token END

%start Input
%%

Input:
  %empty
| Input Line
;

Line:
     END
     | Expression END { printf("Result: %f\n", $1); }
;

Expression:
     NUMBER
| Expression Expression '+' { $$=$1+$2; }
| Expression Expression '-' { $$=$1-$2; }
| Expression Expression '*' { $$=$1*$2; }
| Expression Expression '/' { $$=$1/$2; }
| Expression 'n' { $$=-$1; }
| Expression Expression 'n' { $$=pow($1,$2); }
| '(' Expression ')' { $$=$2; }
;

%%

void yyerror(char const *s) {
  fprintf(stderr, "%s\n", s);
}

int yylex(void) {
  int c = getchar();
  while(c == ' ' || c == '\t') {
    c = getchar();
    if(c == '.' || isdigit(c)) {
      ungetc(c, stdin);
      scanf("%lf", &yylval);
      return NUMBER;
    } else if(c == EOF) {
      return 0;
    } else {
      return c;
    }

  }
}

int main() {
  return yyparse();
}
