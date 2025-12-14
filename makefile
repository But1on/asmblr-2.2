CC := g++

SRC_DIR := src
BIN_DIR := bin

PROGRAM := $(BIN_DIR)/iEdit

CFLAGS := -std=c++17 -Wall -Wextra -g

DEPFLAGS = -MMD -MF $(BIN_DIR)/$(*F).d

SRCS := $(wildcard $(SRC_DIR)/*.cpp)
OBJS := $(patsubst $(SRC_DIR)/%.cpp,$(BIN_DIR)/%.o,$(SRCS))
DEPS := $(OBJS:.o=.d)

.PHONY: all clean rebuild run

all: $(PROGRAM)

$(PROGRAM): $(OBJS)
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $^ -o $@
	@echo "LINKED: $(@F)"

$(BIN_DIR)/%.o: $(SRC_DIR)/%.cpp | $(BIN_DIR)
	@mkdir -p $(BIN_DIR)
	$(CC) $(CFLAGS) $(DEPFLAGS) -c $< -o $@
	@echo "COMPILED: $(@F)"

$(BIN_DIR):
	@mkdir -p $(BIN_DIR)

-include $(DEPS)

clean:
	@echo "Cleaning..."
	@rm -rf $(BIN_DIR)
	@echo "Done."

rebuild: clean all

run: $(PROGRAM)
	./$(PROGRAM)