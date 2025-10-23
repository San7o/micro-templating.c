## --- Settings ---

CFLAGS=-Wall -Werror -Wpedantic -Wextra -ggdb -std=c99
LDFLAGS=
CC=gcc

OUT_NAME=micro-templating
OBJ=micro-templating.o

EXAMPLES=examples/blog_example.html

## --- Commands ---

# --- Targets ---

all: $(OUT_NAME)

run: $(OUT_NAME)
	chmod +x $(OUT_NAME)
	./$(OUT_NAME) example.template example.html
	gcc example.html.c -o example
	./example

test: $(OUT_NAME) $(EXAMPLES)

%.html: %.template
	./$(OUT_NAME) $< $@
	gcc $(shell basename $@.c) -o example
	./example


$(OUT_NAME): $(OBJ)
	$(CC) $(OBJ) $(LDFLAGS) $(CLAGS) -o $(OUT_NAME)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm $(OBJ) 2>/dev/null || :

distclean:
	rm $(OUT_NAME) 2>/dev/null || :
