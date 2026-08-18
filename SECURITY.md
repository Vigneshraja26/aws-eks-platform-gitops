# Security

This repository is intended as a public reference implementation for AWS,
Terraform, Kubernetes and GitOps practices.

## Security principles

- No cloud credentials are committed to Git.
- Secrets are retrieved at runtime from a secrets manager.
- Terraform state is stored remotely and is never committed.
- Sensitive Terraform variable files are excluded through `.gitignore`.
- Kubernetes secrets are managed through External Secrets patterns.
- IAM permissions should follow least-privilege principles.
- Production credentials should use short-lived authentication where possible.

## Reporting

Please do not open a public issue containing credentials, tokens,
private keys, or other sensitive information.
