TARGET = zfetch
DEV_TARGET = $(TARGET)-dev
SRC = zfetch.c

CC = cc
WARNINGS = -Wall -Wextra -Werror -pedantic-errors -Wwrite-strings
CFLAGS = $(WARNINGS) -std=c99
SAN = address,undefined

PROD_FLAGS = -O3
DEV_FLAGS = -O1 -g -fno-omit-frame-pointer \
			-fsanitize=$(SAN) -fno-sanitize-recover=all

.PHONY: all prod dev clean

all: prod

prod: $(TARGET)

dev: $(DEV_TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) $(PROD_FLAGS) $^ -o $@

$(DEV_TARGET): $(SRC)
	$(CC) $(CFLAGS) $(DEV_FLAGS) $^ -o $@

clean:
	rm -f *.o *.a $(TARGET) $(DEV_TARGET)
