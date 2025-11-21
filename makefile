CC = gcc
CFLAGS = -Wall -Wextra -std=c99
TARGETS = fork output sim

all: $(TARGETS)

fork: the1st.c
	$(CC) $(CFLAGS) -o $@ $<


output: assfile1.c assfile2.c
	$(CC) $(CFLAGS) -o $@ assfile1.c assfile2.c

sim: simple1.c
	$(CC) $(CFLAGS) -o $@ $<

clean:
	rm -f $(TARGETS)

test: all
	@echo "=== Testing fork (process creation) ==="
	./fork
	@echo ""
	@echo "=== Testing output (linker demo) ==="
	./output
	@echo ""
	@echo "=== Testing sim (simple program) ==="
	./sim

libcheck: sim
	@echo "=== Checking dynamic libraries for sim ==="
	ldd sim
help:
	@echo "Available targets:"
	@echo "  all     - Build all programs (default)"
	@echo "  clean   - Remove all compiled programs"
	@echo "  test    - Build and run all programs"
	@echo "  libcheck- Check dynamic libraries used by sim"
	@echo "  help    - Show this help message"

.PHONY: all clean test libcheck help
