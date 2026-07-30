# 🏗️ Enterprise Terraform Platform

**Production‑grade Infrastructure as Code for AWS multi‑account environments.**

[![CI](https://github.com/rsync-cloud/enterprise-terraform-platform/actions/workflows/terraform-ci.yml/badge.svg)](https://github.com/rsync-cloud/enterprise-terraform-platform/actions/workflows/terraform-ci.yml)
[![Security Scan](https://github.com/rsync-cloud/enterprise-terraform-platform/actions/workflows/security-scan.yml/badge.svg)](https://github.com/rsync-cloud/enterprise-terraform-platform/actions/workflows/security-scan.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Terraform Version](https://img.shields.io/badge/Terraform-%E2%89%A5%201.13-blue)](https://www.terraform.io)

## Overview

This repository provides a modular, composable Terraform platform for provisioning
and managing AWS infrastructure at enterprise scale. It embodies the practices of
a mature Platform Engineering team:

- **Reusable modules** for networking, compute, storage, and security.
- **Multi‑environment, multi‑region** deployments (`dev`, `staging`, `production`).
- **Remote state** with locking in S3/DynamoDB.
- **GitHub OIDC** for secure, keyless CI/CD authentication.
- **Comprehensive automation** with GitHub Actions for linting, testing, and deployment.
- **Policy as Code** enforced through `tfsec`, `checkov`, `tflint`, and IAM least privilege.

Whether you're on‑boarding a new service or building an entire landing zone,
the platform gives you a consistent, auditable, and scalable foundation.

## Architecture

```mermaid
graph TD
    subgraph AWS Organization
        A[Management Account]
        subgraph Prod Account
            B[VPC]
            C[EKS Cluster]
            D[RDS Aurora]
        end
        subgraph Staging Account
            E[VPC]
            F[EKS Cluster]
            G[RDS Aurora]
        end
        subgraph Dev Account
            H[VPC]
            I[EKS Cluster]
            J[RDS Aurora]
        end
    end

    A -- "OIDC Provider" --> GitHub
    GitHub -- "Assume Role" --> AWS

    style A fill:#f9f,stroke:#333
    style GitHub fill:#ff9,stroke:#333
```

## Repository Structure

```
enterprise-terraform-platform/
├── bootstrap/           # Remote state, IAM roles, OIDC setup
├── modules/             # Reusable Terraform modules (VPC, IAM, S3, EKS, …)
├── environments/        # Per‑environment configuration (dev, staging, prod)
├── examples/            # Standalone module usage examples
├── scripts/             # Utility scripts (e.g., state migration)
├── tests/               # Terratest integration tests
├── docs/                # Architecture decision records, diagrams
└── .github/             # CI/CD workflows, issue/PR templates
```

## Quick Start – Deploying the Platform

> **You do not need to deploy right now.** These instructions explain how you
> would go from zero to a running infrastructure.

### 1. Prerequisites

- **Terraform** ≥ 1.13
- **AWS CLI** configured, or **GitHub OIDC** (preferred)
- **Git** and the tools listed in `.tool-versions`

### 2. Bootstrap (first time only)

The bootstrap creates the S3 backend, DynamoDB lock table, and the GitHub OIDC
role that CI will use.

```bash
cd bootstrap
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars – provide a globally unique S3 bucket name,
# your AWS region, and optionally your GitHub org/repo for OIDC.
terraform init
terraform plan
terraform apply
```

After the bootstrap resources are created, copy the `backend.tf.example` into
each environment directory and replace the placeholders with the actual bucket
name, KMS key ARN, and region.

### 3. Configure an Environment

Each environment (`dev`, `staging`, `production`) lives under `environments/`.
For example, to deploy the `dev` environment:

```bash
cd environments/dev
cp terraform.tfvars.example terraform.tfvars   # edit with real values
terraform init
terraform plan
terraform apply
```

### 4. Let GitHub Actions Deploy for You

Once the bootstrap OIDC role is in place, you can let CI do the heavy lifting.
Set the AWS account ID as a GitHub secret (`AWS_ACCOUNT_ID`), and every push
to `main` will automatically plan and apply the `dev` environment (see
`terraform-ci.yml`). You can extend the workflow to include staging and production
with approval gates.

## CI/CD Pipelines

All automation lives in `.github/workflows/`. Here's what runs and when:

| Workflow | File | Trigger | What It Does |
|----------|------|---------|--------------|
| **Terraform CI** | `terraform-ci.yml` | Push/PR to `main` (any `.tf` change) | Format check, validation, linting, security scan, and a deploy job (for `dev` on merge). |
| **Security Scanning** | `security-scan.yml` | Weekly schedule + push/PR to `main` | CodeQL analysis, dependency review, `tfsec`, `checkov`. |
| **Release** | `release.yml` | Git tag `v*` | Generates a changelog and creates a GitHub Release. |
| **Documentation** | `docs.yml` | Push to `main` (docs changes) | Builds and deploys documentation to GitHub Pages (if enabled). |

## Code Quality & Security

We enforce a strict quality bar using multiple layers:

- **Pre‑commit hooks**: `trailing-whitespace`, `end-of-file-fixer`, `check-yaml`, `detect-aws-credentials`, `detect-private-key`
- **Terraform tools**: `terraform fmt`, `terraform validate`, `tflint`, `tfsec`, `terraform-docs`
- **Additional linters**: `markdownlint`, `yamllint`, `shellcheck`
- **CI gates**: every pull request must pass formatting, validation, linting, and security scans before merging.

You can run all checks locally:

```bash
make precommit-run          # run all pre-commit hooks
make fmt                    # format all Terraform files
make lint                   # tflint
make security               # tfsec + checkov
make docs                   # regenerate module READMEs
```

## Modules

Each module is documented, tested, and follows the same interface.

| Module | Description |
|--------|-------------|
| `vpc` | Multi‑AZ VPC with public/private subnets, NAT gateways, and VPC endpoints |
| `security-group` | Flexible security group with rule chaining |
| `iam` | IAM roles, policies, and instance profiles |
| `s3` | S3 buckets with versioning, encryption, and lifecycle policies |
| `kms` | KMS keys with automatic rotation and alias management |
| `eks` | EKS cluster with managed node groups, IRSA, and network policies |
| `rds` | RDS Aurora with encryption, backups, and multi‑AZ |
| `route53` | DNS zones and records |
| `acm` | TLS certificates with automated validation |
| `cloudwatch` | Log groups, metrics, alarms, and dashboards |
| `secrets-manager` | Secrets management with rotation |

## Security

- **No secrets in code** – everything is managed through OIDC or AWS Secrets Manager.
- **Least privilege IAM** – every module defines minimal required permissions.
- **Encryption at rest** by default for all storage resources.
- **Network segmentation** – private subnets, restrictive security groups.
- **Vulnerability scanning** on every PR (Dependabot, CodeQL, `tfsec`, `checkov`).

See [SECURITY.md](SECURITY.md) for our full policy.

## Contributing

We welcome contributions! Please read [CONTRIBUTING.md](CONTRIBUTING.md) first.
Make sure your code follows our standards and includes tests.

## License

This project is licensed under the MIT License – see [LICENSE](LICENSE).

## Acknowledgements

Built with years of experience in Platform Engineering, SRE, and Cloud‑native
operations.
```

<!-- BEGIN_TF_DOCS -->
## Requirements

No requirements.

## Providers

No providers.

## Modules

No modules.

## Resources

No resources.

## Inputs

No inputs.

## Outputs

No outputs.
<!-- END_TF_DOCS -->
