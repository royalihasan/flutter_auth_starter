.PHONY: help setup run web analyze clean

DEVICE ?= linux

help:
	@echo "make setup    - create .env (if missing) and install packages"
	@echo "make run      - run the app (DEVICE=linux by default)"
	@echo "make web      - run in Chrome"
	@echo "make analyze  - check the code for problems"
	@echo "make clean    - remove build files"

setup:
	@test -f .env || (cp .env.example .env && echo "Created .env - add your Supabase values")
	flutter pub get

run: setup
	flutter run -d $(DEVICE)

web:
	$(MAKE) run DEVICE=chrome

analyze:
	flutter analyze

clean:
	flutter clean
