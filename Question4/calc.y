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
     | Expression END { printf("\n"); }
;

Expression:
  Expression PLUS Expression { printf("+"); }
| Expression MINUS Expression { printf("-"); }
| Expression TIMES Expression { printf("*");; }
| Expression DIVIDE Expression
            {
              if($3)
                printf("/");
              else
              {
                $$ = 1;
                fprintf(stderr, "Division by zero.\n");
              }
            }
| MINUS Expression %prec NEG { printf("-"); }
| Expression POWER Expression { printf("pow()"); }
  /* Ceiling */
| CEIL LEFT Expression RIGHT { printf("ceil()"); }
  /* Floor */
| FLOOR LEFT Expression RIGHT { printf("floor()"); }
  /* Modulo*/
| Expression MOD Expression { printf("%"); }
/*  Absolute Grammar*/
| ABS LEFT Expression RIGHT { printf("abs()"); }
/* Square Root */
| SQRT LEFT Expression RIGHT { printf("sqrt()"); }
| LOG LEFT Expression RIGHT { printf("log()"); }
| LOG10 LEFT Expression RIGHT { printf("log10()"); }
| EXP LEFT Expression RIGHT { printf("exp()"); }
| COS LEFT Expression RIGHT { printf("cos()"); }
| SIN LEFT Expression RIGHT { printf("sin()"); }
| TAN LEFT Expression RIGHT { printf("tan()"); }
| ACOS LEFT Expression RIGHT { printf("acos()"); }
| ASIN LEFT Expression RIGHT { printf("asin()"); }
| ATAN LEFT Expression RIGHT { printf("atan()"); }
| LEFT Expression RIGHT { $$=$2; }
| NUMBER { printf("%g ", yylval); }
;

%%

int yywrap() {}

int yyerror(char *s) {
  printf("%s\n", s);
}

int main() {
  if (yyparse())
     fprintf(stderr, "Successful parsing.\n");
  else
     fprintf(stderr, "error found.\n");
}
