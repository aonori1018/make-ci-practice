hello: main.o greet.o
	gcc main.o greet.o -o hello

main.o: main.c greet.h
	gcc -c main.c -o main.o

greet.o: greet.c greet.h
	gcc -c greet.c -o greet.o

.PHONY: clean
clean:
	rm -f hello main.o greet.o
