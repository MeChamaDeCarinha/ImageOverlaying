CC       := g++
TARGET   := main
BUILDDIR := build
SRCDIR   := src
SRCEXT   := cpp

CFLAGS   := -std=c++17 -g

SOURCES  := $(wildcard $(SRCDIR)/*.$(SRCEXT))
OBJECTS  := $(patsubst $(SRCDIR)/%, $(BUILDDIR)/%, $(SOURCES:.$(SRCEXT)=.o))

$(BUILDDIR)/%.o: $(SRCDIR)/%.$(SRCEXT)
	@printf "\e[33m\e[1mBuilding...\e[0m\n"
	@mkdir -p $(BUILDDIR)
	@echo "  $(notdir $@) from $(notdir $<)"
	@$(CC) $(CFLAGS) -c -o $@ $<

$(TARGET): $(OBJECTS)
	@printf "\e[35m\e[1mLinking...\e[0m\n"
	@echo "  $(notdir $(OBJECTS))"
	@$(CC) $(CFLAGS) -o $@ $^

.PHONY: clean run

clean:
	@printf "\e[31m\e[1mCleaning...\e[0m\n"
	@rm -rf $(BUILDDIR) $(TARGET)

run: $(TARGET)
	@printf "\e[33m\e[1mRunning $(TARGET)\e[0m\n"
	@./$(TARGET)
