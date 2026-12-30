

README.md: guessinggame.sh
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "## Project Information" >> README.md
	@echo "" >> README.md
	@echo "- Generated on: $$(date '+%Y-%m-%d %H:%M:%S')" >> README.md
	@echo "- Number of lines of code: $$(wc -l < guessinggame.sh)" >> README.md
	@echo "" >> README.md
	@echo "## Description" >> README.md
	@echo "A Bash game where users guess the number of files in the current directory." >> README.md
	@echo "" >> README.md
	@echo "## How to play" >> README.md
	@echo "Run: bash guessinggame.sh" >> README.md

.PHONY: all clean

all: README.md

clean:
	rm -f README.md
