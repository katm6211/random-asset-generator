CC := gcc
CFLAGS := -Wall -Wextra -std=c11 -O0 -g
LDFLAGS := 
LDLIBS :=

TARGET := hello
SRCS := hello.c
OBJS := $(SRCS:.c=.o)

.PHONY: all clean # all clean are targets, not files 

all: $(TARGET)

# link step: objects -> executable 
$(TARGET): $(OBJS)
	$(CC) $(LDFLAGS) $^ -o $@ $(LDLIBS) 

# compile step: one .c -> one .o (no linking)
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(TARGET)
