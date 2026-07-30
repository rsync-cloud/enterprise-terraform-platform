# Bootstrap

This directory contains Terraform code to bootstrap the **remote state backend**
and **GitHub OIDC integration** for the `enterprise-terraform-platform`.

## What It Creates

- **S3 bucket** – stores Terraform state files, versioned and encrypted with KMS.
- **DynamoDB table** – used for state locking to prevent concurrent modifications.
- **KMS key** – encrypts the S3 bucket content.
- **GitHub OIDC provider and IAM role** – allows GitHub Actions to assume an AWS role
  without long‑lived credentials (optional, controlled by `create_github_oidc_role`).

## Requirements

- Terraform ≥ 1.13
- AWS CLI credentials with permission to create S3, DynamoDB, IAM, and KMS resources.

## Usage

1. **Configure variables**
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   # Edit terraform.tfvars with your AWS region, a globally unique bucket name, etc.
