.PHONY: all clean

CC = gcc
CFLAGS = -g

TARGET_NAME = clox
BIN_DIR = bin
TARGET = $(BIN_DIR)/$(TARGET_NAME)

SRCS = $(wildcard *.c)
HDRS = $(wildcard *.h)

all: $(TARGET)


$(TARGET): $(SRCS) $(HDRS)
	@mkdir -p $(BIN_DIR)
	$(CC) $(CFLAGS) -o $(TARGET) $(SRCS)


clean:
	rm -rf bin/

