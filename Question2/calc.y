%{
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#define YYSTYPE double
%}

%token NUMBER
%token PLUS MINUS TIMES DIVIDE POWER MOD ABS
%token EXP MODF
%token COS SIN TAN
%token ACOS ASIN ATAN
%token CEIL FLOOR SQRT
%token LOG LOG10
%token LEFT RIGHT
%token END

%left PLUS MINUS
%left TIMES DIVIDE
%left NEG
%right POWER

%start Input
%%

Input:

     | Input Line
;

Line:
     END
     | Expression END { printf("Result: %f\n", $1); }
;

Expression:
     NUMBER { $$=$1; }
| Expression PLUS Expression { $$=$1+$3; }
| Expression MINUS Expression { $$=$1-$3; }
| Expression TIMES Expression { $$=$1*$3; }
| Expression DIVIDE Expression
            {
              if($3)
                $$ = $1 / $3;
              else
              {
                $$ = 1;
                fprintf(stderr, "Division by zero.\n");
              }
            }
| MINUS Expression %prec NEG { $$=-$2; }
| Expression POWER Expression { $$=pow($1,$3); }
  /* Ceiling */
| CEIL LEFT Expression RIGHT { $$=ceil($3); }
  /* Floor */
| FLOOR LEFT Expression RIGHT { $$=floor($3); }
  /* Modulo*/
| Expression MOD Expression { $$ = fmod($1, $3); }
/*  Absolute Grammar*/
| ABS LEFT Expression RIGHT { $$ = fabs($3); }
/* Square Root */
| SQRT LEFT Expression RIGHT { $$=sqrt($3); }
| LOG LEFT Expression RIGHT { $$=log($3); }
| LOG10 LEFT Expression RIGHT { $$=log10($3); }
| EXP LEFT Expression RIGHT { $$=exp($3); }
| COS LEFT Expression RIGHT { $$=cos($3 * 3.14159265/180.0); }
| SIN LEFT Expression RIGHT { $$=sin($3 * 3.14159265/180.0); }
| TAN LEFT Expression RIGHT { $$=tan($3 * 3.14159265/180.0); }
| ACOS LEFT Expression RIGHT { $$=(acos($3)*180.0/3.14159265); }
| ASIN LEFT Expression RIGHT { $$=(asin($3)*180.0/3.14159265); }
| ATAN LEFT Expression RIGHT { $$=(atan($3)*180.0/3.14159265); }
| LEFT Expression RIGHT { $$=$2; }
;

%%

int yywrap() {}

int yyerror(char *s) {
  printf("%s\n", s);
}

int factorial(int n) {
  return (n==1 || n == 0) ? 1 : factorial(n-1)*n;
}

int main() {
  if (yyparse())
     fprintf(stderr, "Successful parsing.\n");
  else
     fprintf(stderr, "error found.\n");
}
