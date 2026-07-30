# Contributing to enterprise-terraform-platform

First off, thank you for considering contributing!
This document provides guidelines to help you get started.

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Development Environment](#development-environment)
- [Branching Strategy](#branching-strategy)
- [Commit Messages](#commit-messages)
- [Pull Request Process](#pull-request-process)
- [Coding Standards](#coding-standards)
- [Testing](#testing)
- [Documentation](#documentation)

## Code of Conduct

This project adheres to a [Code of Conduct](CODE_OF_CONDUCT.md). By participating, you agree to uphold it.

## Development Environment

Required tools:

- Terraform >= 1.13
- Go 1.21+ (for Terratest)
- pre-commit
- tflint, tfsec, checkov, terraform-docs

Install pre-commit hooks:

```bash
make precommit-install
