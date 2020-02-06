%{
#define YYSTYPE double
#include "calc.tab.h"
#include <stdlib.h>
%}

white [ \t]+
digit [0-9]
integer {digit}+
exponent [eE][+-]?{integer}
real {integer}("."{integer})?{exponent}?

%%

{white} { }
{real} { yylval=atof(yytext);
 return NUMBER;
}

"+" return PLUS;
"-" return MINUS;
"*" return TIMES;
"/" return DIVIDE;
"^" return POWER;
"%" return MOD;
("abs"|"ABS") return ABS;
("ceil"|"CEIL") return CEIL;
("floor"|"FLOOR") return FLOOR;
("sqrt"|"SQRT") return SQRT;
("log"|"LOG") return LOG;
("log10"|"LOG10") return LOG10;
("exp"|"EXP") return EXP;
("cos"|"COS") return COS;
("sin"|"SIN") return SIN;
("tan"|"TAN") return TAN;
("acos"|"ACOS") return ACOS;
("asin"|"ASIN") return ASIN;
("atan"|"ATAN") return ATAN;
"(" return LEFT;
")" return RIGHT;
"\n" return END;
