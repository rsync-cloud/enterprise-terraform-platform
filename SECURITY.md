# Security Policy

## Supported Versions

We release patches for security vulnerabilities in the most recent major version.
Older versions may not receive fixes.

| Version | Supported          |
| ------- | ------------------ |
| 1.x     | :white_check_mark: |

## Reporting a Vulnerability

If you discover a security issue, please **do not** open a public GitHub issue.
Instead, email us at [security@rsync.cloud](mailto:security@rsync.cloud).

We will respond within 48 hours and work on a fix. We follow coordinated disclosure.

## Security Best Practices

- All Terraform code is scanned with `tfsec` and `checkov` on every PR.
- No AWS credentials are ever stored in the repository.
- Authentication is handled via OIDC where possible.
- Secrets are managed with AWS Secrets Manager or SSM Parameter Store.

Thank you for helping keep the platform secure.
