SHELL := /bin/bash

.PHONY: help setup rename hooks gen-code gen-code-watch build-apk build-ipa

help:
	@echo "Available commands:"
	@echo "  make setup                 # Create env files and install dependencies"
	@echo "  make rename NAME=\"My App\" ID=com.company.app  # Set the app name and ID"
	@echo "  make hooks                 # Enable the shared git hooks (optional)"
	@echo "  make gen-code              # Generate code once"
	@echo "  make gen-code-watch        # Watch and regenerate code"
	@echo "  make build-apk FLAVOR=dev  # Build Android APK (dev|stg|prod)"
	@echo "  make build-ipa FLAVOR=dev  # Build iOS IPA (dev|stg|prod)"

setup:
	@./scripts/setup_env.sh
	@if command -v fvm >/dev/null 2>&1; then fvm install && fvm flutter pub get; else flutter pub get; fi

rename:
	@if command -v fvm >/dev/null 2>&1; then fvm dart tool/rename_app.dart "$(NAME)" "$(ID)"; else dart tool/rename_app.dart "$(NAME)" "$(ID)"; fi

hooks:
	@git config core.hooksPath .githooks
	@echo "Git hooks enabled. Undo with: git config --unset core.hooksPath"

gen-code:
	@./scripts/generate_code.sh build

gen-code-watch:
	@./scripts/generate_code.sh watch

build-apk:
	@./scripts/build_app.sh apk $(or $(FLAVOR),dev)

build-ipa:
	@./scripts/build_app.sh ipa $(or $(FLAVOR),dev)
