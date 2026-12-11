CC = cc
CFLAGS = -Wall -Wextra -O2 -Wno-deprecated-declarations
LDFLAGS = -framework GLUT -framework OpenGL
TARGET = doomc
SRC = main.c

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $@ $< $(LDFLAGS)

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(TARGET)

.PHONY: all run clean
