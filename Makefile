CC := gcc
# DEBUG - CFLAGS := -Wall -Wextra -std=c11 -O0 -g
CFLAGS := -Wall -Wextra -std=c11 -O2
LDFLAGS := 
LDLIBS :=

# directories
SRC_DIR := src
OBJ_DIR := build/obj
BIN_DIR := build/bin


TARGET := $(BIN_DIR)/rag # executable is called rag in BIN dir
SRCS := $(wildcard $(SRC_DIR)/*.c) # any .c file in SRC dir
OBJS    := $(patsubst $(SRC_DIR)/%.c, $(OBJ_DIR)/%.o, $(SRCS))  # any .c file in SRC dir and compile into .o in OBJ dir

.PHONY: all clean # all clean are targets, not files 

all: $(TARGET)

# link step: objects -> executable 
$(TARGET): $(OBJS)
	@mkdir -p $(dir $@)
	$(CC) $(LDFLAGS) $^ -o $@ $(LDLIBS) 

# compile step: one .c in SRC dir -> one .o in OBJ dir (no linking)
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -rf build
