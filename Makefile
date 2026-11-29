GO ?= go
BUILD_DIR ?= bin
BINARY ?= $(BUILD_DIR)/api
PORT ?= 8000
ENV ?= development

.PHONY: help run build test test-race coverage vet fmt tidy clean

help: ## Show available targets
	@awk 'BEGIN {FS = ":.*##"} /^[a-zA-Z_-]+:.*##/ { printf "  %-12s %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

run: ## Run the API server (PORT=8000 ENV=development)
	$(GO) run ./cmd/api -port=$(PORT) -env=$(ENV)

build: ## Build the API binary
	mkdir -p $(BUILD_DIR)
	$(GO) build -o $(BINARY) ./cmd/api

test: ## Run tests
	$(GO) test ./...

test-race: ## Run tests with the race detector
	$(GO) test -race ./...

coverage: ## Run tests and write coverage.out
	$(GO) test -coverprofile=coverage.out ./...

vet: ## Run go vet
	$(GO) vet ./...

fmt: ## Format Go source files
	$(GO) fmt ./...

tidy: ## Tidy Go module dependencies
	$(GO) mod tidy

clean: ## Remove build and coverage artifacts
	rm -f $(BINARY) coverage.out
