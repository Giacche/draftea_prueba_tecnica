.PHONY: get gen analyze test web clean format

FLUTTER ?= flutter
DART ?= dart

get:
	$(FLUTTER) pub get

gen:
	$(FLUTTER) pub run build_runner build --delete-conflicting-outputs
	$(FLUTTER) gen-l10n

analyze:
	$(FLUTTER) analyze

format:
	$(DART) format lib test

test:
	$(FLUTTER) test --coverage

web:
	$(FLUTTER) run -d chrome

clean:
	$(FLUTTER) clean && $(FLUTTER) pub get
