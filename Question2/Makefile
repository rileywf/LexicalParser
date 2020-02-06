calc:
	bison -d calc.y
	flex  -o calc.lex.c calc.lex
	gcc  -o calc calc.lex.c calc.tab.c -lfl -lm

clean:
	rm -f calc calc.lex.c calc.tab.c calc.tab.h
