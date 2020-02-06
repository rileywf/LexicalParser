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
| FLOOR LEFT Expression RIGHT { printf("-"); }
  /* Modulo*/
| Expression MOD Expression { printf("-"); }
/*  Absolute Grammar*/
| ABS LEFT Expression RIGHT { printf("-"); }
/* Square Root */
| SQRT LEFT Expression RIGHT { printf("-"); }
| LOG LEFT Expression RIGHT { printf("-"); }
| LOG10 LEFT Expression RIGHT { printf("-"); }
| EXP LEFT Expression RIGHT { printf("-"); }
| COS LEFT Expression RIGHT { printf("-"); }
| SIN LEFT Expression RIGHT { printf("-"); }
| TAN LEFT Expression RIGHT { printf("-"); }
| ACOS LEFT Expression RIGHT { printf("-"); }
| ASIN LEFT Expression RIGHT { printf("-"); }
| ATAN LEFT Expression RIGHT { printf("-"); }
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
