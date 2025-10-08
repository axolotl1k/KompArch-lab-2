CXX        := g++
AR_TOOL    := ar
CXX_FLAGS  := -std=c++17 -O2 -Wall -Wextra -Iinclude

SRC_PATH   := src
BUILD_PATH := build

STATIC_LIB := libcalculator.a
EXEC_FILE  := calc_app

LIB_SOURCES := $(SRC_PATH)/calc.cpp
APP_SOURCES := $(SRC_PATH)/main.cpp

LIB_OBJECTS := $(BUILD_PATH)/calc.o
APP_OBJECTS := $(BUILD_PATH)/main.o

.PHONY: all clean
all: $(EXEC_FILE)

$(EXEC_FILE): $(STATIC_LIB) $(APP_OBJECTS)
	$(CXX) $(CXX_FLAGS) $(APP_OBJECTS) -L. -lcalculator -o $@

$(STATIC_LIB): $(LIB_OBJECTS)
	$(AR_TOOL) rcs $@ $^

$(BUILD_PATH)/%.o: $(SRC_PATH)/%.cpp | $(BUILD_PATH)
	$(CXX) $(CXX_FLAGS) -c $< -o $@

$(BUILD_PATH):
	mkdir -p $(BUILD_PATH)

clean:
	rm -rf $(BUILD_PATH) $(STATIC_LIB) $(EXEC_FILE)

