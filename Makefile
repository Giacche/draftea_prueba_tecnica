.PHONY: get gen analyze test web clean format

get:
	flutter pub get

gen:
	flutter pub run build_runner build --delete-conflicting-outputs
	flutter gen-l10n

analyze:
	flutter analyze

format:
	dart format lib test

test:
	flutter test --coverage

web:
	flutter run -d chrome

clean:
	flutter clean && flutter pub get
