# Makefile for ChameleonUltraGUI Flutter Project
# Usage: make <target>
# Full list: make help
# IMPORTANT: All targets run flutter/dart commands from within the chameleonultragui/ directory
# Flutter path: /home/bimo/flutter/bin/flutter

FLUTTER ?= /home/bimo/flutter/bin/flutter
DART ?= /home/bimo/flutter/bin/dart

# Project paths - relative to Makefile location
FLUTTER_PROJECT := chameleonultragui

# Default target
.PHONY: help lint clean test build run api docs

help: ## Show this help message
	@echo "Usage: make <target>"
	@echo ""
	@echo "Available targets:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "} {printf "  %-15s %s\n", $$1, $$2}'

# Run a command from within the Flutter project directory
define RUN_IN_PROJECT
	@cd $(FLUTTER_PROJECT) && $$@
endef

lint: ## Run Dart analyzer and Flutter format check
	@echo "Running dart analyze inside $(FLUTTER_PROJECT)..."
	cd $(FLUTTER_PROJECT) && $(DART) analyze
	@echo "Running flutter format check..."
	cd $(FLUTTER_PROJECT) && $(FLUTTER) format --check .

clean: ## Clean build artifacts
	@echo "Cleaning build artifacts..."
	rm -rf build/*
	@echo "Running flutter clean..."
	cd $(FLUTTER_PROJECT) && $(FLUTTER) clean
	@echo "Clean complete."

test: ## Run Flutter tests
	@echo "Running Flutter tests..."
	cd $(FLUTTER_PROJECT) && $(FLUTTER) test

api: ## Generate API documentation
	@echo "Generating API docs..."
	cd $(FLUTTER_PROJECT) && $(FLUTTER) docs --output ../docs/api

build: ## Build the Flutter app for all platforms
	@echo "Building Flutter app for all platforms..."
	cd $(FLUTTER_PROJECT) && $(FLUTTER) build apk --release
	cd $(FLUTTER_PROJECT) && $(FLUTTER) build appbundle --release
	cd $(FLUTTER_PROJECT) && $(FLUTTER) build macos --release
	cd $(FLUTTER_PROJECT) && $(FLUTTER) build linux --release
	cd $(FLUTTER_PROJECT) && $(FLUTTER) build windows --release
	@echo "Build complete for all platforms."

run: ## Run the Flutter app
	@echo "Running Flutter app..."
	cd $(FLUTTER_PROJECT) && $(FLUTTER) run

# Platform-specific builds
build-android: ## Build Android APK
	@echo "Building Android APK..."
	cd $(FLUTTER_PROJECT) && $(FLUTTER) build apk --release

build-ios: ## Build iOS IPA (macOS only)
	@echo "Building iOS IPA..."
	cd $(FLUTTER_PROJECT) && $(FLUTTER) build ipa --release

build-web: ## Build web version
	@echo "Building web version..."
	cd $(FLUTTER_PROJECT) && $(FLUTTER) build web --release

# Watch mode for development
watch: ## Watch for file changes (dart analyze)
	@echo "Watching for changes..."
	cd $(FLUTTER_PROJECT) && $(DART) watch .

# Sync and run
sync: ## Sync settings and run
	@echo "Running flutter pub get..."
	cd $(FLUTTER_PROJECT) && $(FLUTTER) pub get
	@echo "Running app..."
	cd $(FLUTTER_PROJECT) && $(FLUTTER) run

# Pub get (install dependencies)
pub-get: ## Install Flutter dependencies
	@echo "Installing Flutter dependencies..."
	cd $(FLUTTER_PROJECT) && $(FLUTTER) pub get

pub-upgrade: ## Upgrade Flutter dependencies
	@echo "Upgrading Flutter dependencies..."
	cd $(FLUTTER_PROJECT) && $(FLUTTER) pub upgrade