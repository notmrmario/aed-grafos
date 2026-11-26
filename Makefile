CC = g++
override FLAGS += -O3 -Wextra -Wall -Wpedantic -Werror -MMD -MP

SRCS := $(wildcard src/*.cpp)
OBJS := $(patsubst src/%.cpp,obj/%.o,$(SRCS))
DEPS := $(wildcard obj/*.d)

TARGET := bin/prog

# ifndef VERBOSE
# .SILENT:
# endif

$(TARGET): $(OBJS) | bin
	$(CC) $(FLAGS) $^ -o $(TARGET)

obj/%.o: src/%.cpp | obj
	$(CC) $(FLAGS) -c $< -o $@

obj bin:
	mkdir -p $@

.PHONY: run clean

run:
	make
	$(TARGET)

clean:
	rm $(OBJS) $(DEPS) $(TARGET) 2> /dev/null || true

# TODO: añadir recetas de descarga de los datos que elijamos

# esto incluye las dependencias que genera el compilador al hacer los .o automaticamente
-include $(DEPS)