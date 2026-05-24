CC=gcc

DEBUG_FLAGS=-g -Wall
RELEASE_FLAGS=-O2

MODE ?= DEBUG

ifeq ($(MODE),DEBUG)
CFLAGS=$(DEBUG_FLAGS)
else
CFLAGS=$(RELEASE_FLAGS)
endif

SRC=$(wildcard src/*.c)
OBJ=$(patsubst src/%.c,build/%.o,$(SRC))

all: bin/add_student bin/search_student bin/display_student

build/%.o: src/%.c
	mkdir -p build
	$(CC) $(CFLAGS) -Iinclude -MMD -c $< -o $@

bin/add_student: apps/addapp.c $(OBJ)
	mkdir -p bin
	$(CC) $(CFLAGS) -Iinclude $^ -o $@

bin/search_student: apps/searchapp.c $(OBJ)
	mkdir -p bin
	$(CC) $(CFLAGS) -Iinclude $^ -o $@

bin/display_student: apps/displayapp.c $(OBJ)
	mkdir -p bin
	$(CC) $(CFLAGS) -Iinclude $^ -o $@

run:
	./bin/display_student

clean:
	rm -rf build/* bin/*

-include build/*.d
