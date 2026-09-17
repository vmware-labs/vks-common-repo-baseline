# Baseline Makefile. Language variants override lint/test/build with real tooling.
# `make help` lists targets. Tabs (not spaces) indent recipes.

SHELL := /usr/bin/env bash
IMAGE ?= <PLACEHOLDER-registry>/<PLACEHOLDER-repo>:dev
CONTAINER_TOOL ?= $(shell command -v podman >/dev/null 2>&1 && echo podman || echo docker)

.DEFAULT_GOAL := help

.PHONY: help
help: ## Show this help
	@grep -hE '^[a-zA-Z0-9_-]+:.*?## ' $(MAKEFILE_LIST) | \
		awk 'BEGIN{FS=":.*?## "}{printf "  \033[36m%-16s\033[0m %s\n", $$1, $$2}'

.PHONY: hooks
hooks: ## Install and run pre-commit hooks
	pre-commit install
	pre-commit run --all-files

.PHONY: lint
lint: ## Lint (baseline: hooks only; variants add language linters)
	pre-commit run --all-files

.PHONY: test
test: ## Run tests (variants override)
	@echo "No language-specific tests in the baseline. Variants override this target."

.PHONY: build
build: ## Build the project (variants override)
	@echo "No build in the baseline. Variants override this target."

.PHONY: container
container: ## Build the OCI image from the Containerfile
	$(CONTAINER_TOOL) build -f Containerfile -t $(IMAGE) .

.PHONY: docs-serve
docs-serve: ## Preview the Docsy docs site locally (live reload)
	cd docs && hugo server

.PHONY: docs-build
docs-build: ## Build the static docs site
	cd docs && hugo --minify --gc

.PHONY: docs-check
docs-check: ## Lint and link-check docs
	markdownlint docs/content
	@echo "Add a link checker (e.g. lychee) here."

.PHONY: clean
clean: ## Remove build/docs artifacts
	rm -rf bin dist docs/public docs/resources
