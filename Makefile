CC ?= cc
CPPFLAGS += -Ilibs
CFLAGS ?= -O2 -std=gnu11
GL_LIBS ?= -lglut -lGLU -lGL
SOURCES = main.c ani.c libs/graph.c libs/hash.c libs/list.c

.PHONY: all clean
all: ani-demo

ani-demo: $(SOURCES) ani.h $(wildcard libs/*.h)
	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $(SOURCES) $(GL_LIBS) -lm

clean:
	rm -f ani-demo ani-demo.exe
