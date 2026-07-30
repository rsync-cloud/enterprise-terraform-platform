SHELL := /bin/bash
.DEFAULT_GOAL := help

# Variables
TERRAFORM := terraform
TF_DOCS := terraform-docs
TFLINT := tflint
TFSEC := tfsec
CHECKOV := checkov
PRECOMMIT := pre-commit

# Colors
GREEN  := $(shell tput -Txterm setaf 2)
YELLOW := $(shell tput -Txterm setaf 3)
WHITE  := $(shell tput -Txterm setaf 7)
RESET  := $(shell tput -Txterm sgr0)

.PHONY: help init validate fmt lint security docs test clean

help: ## Show this help
	@echo ''
	@echo 'Usage:'
	@echo '  ${YELLOW}make${RESET} ${GREEN}<target>${RESET}'
	@echo ''
	@echo 'Targets:'
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  ${YELLOW}%-20s${GREEN}%s${RESET}\n", $$1, $$2}' $(MAKEFILE_LIST)

init: ## Initialise Terraform providers and modules in all environments
	@echo "Initialising all environments..."
	@find environments -type d -name '*.d' -prune -o -type f -name '*.tf' -exec dirname {} \; | sort -u | xargs -I {} bash -c 'cd {} && $(TERRAFORM) init -upgrade && cd -'

fmt: ## Format all Terraform files
	@echo "Formatting Terraform files..."
	@$(TERRAFORM) fmt -recursive

validate: ## Validate all Terraform configurations
	@echo "Validating Terraform configurations..."
	@find environments modules -type f -name '*.tf' -exec dirname {} \; | sort -u | xargs -I {} bash -c 'cd {} && $(TERRAFORM) validate && cd -'

lint: ## Lint all Terraform files with tflint
	@echo "Linting Terraform..."
	@$(TFLINT) --recursive

security: ## Run security scans (tfsec + checkov)
	@echo "Running tfsec..."
	@$(TFSEC) .
	@echo "Running checkov..."
	@if command -v $(CHECKOV) >/dev/null 2>&1; then $(CHECKOV) --directory . --quiet; else echo "checkov not installed, skipping."; fi

docs: ## Generate Terraform documentation for all modules
	@echo "Generating documentation..."
	@find modules -type d -mindepth 1 -maxdepth 1 -exec bash -c 'cd {} && $(TF_DOCS) markdown table --output-file README.md --output-mode inject .' \;

precommit-install: ## Install pre-commit hooks
	@$(PRECOMMIT) install --install-hooks

precommit-run: ## Run all pre-commit hooks
	@$(PRECOMMIT) run --all-files

test: ## Run all tests (placeholder)
	@echo "Running tests..."
	@echo "Integration tests (Terratest) go here."
	@echo "Unit tests go here."

clean: ## Remove .terraform directories and state files
	@echo "Cleaning up..."
	@find . -type d -name '.terraform' -exec rm -rf {} +
	@find . -type f -name '*.tfstate*' -delete
	@find . -type f -name '*.tfplan' -delete
