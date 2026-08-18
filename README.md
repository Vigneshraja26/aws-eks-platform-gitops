# AWS EKS Platform & GitOps

Production-style AWS platform engineering reference implementation using
Terraform, Amazon EKS, GitHub Actions, Argo CD, Helm, AWS Secrets Manager,
External Secrets, Amazon ECR, RDS and CloudFront.

## Architecture

```text
                    GitHub
                       |
                GitHub Actions
                       |
             +---------+---------+
             |                   |
        Terraform Plan      Terraform Apply
             |                   |
             +---------+---------+
                       |
                    AWS Cloud
                       |
        +--------------+--------------+
        |              |              |
       EKS            ECR            RDS
        |
        |
     Argo CD
        |
   +----+----+
   |         |
  Helm   Applications
   |
   |
External Secrets
   |
AWS Secrets Manager
Technology Stack
Infrastructure
AWS
Terraform
Amazon VPC
Amazon EKS
Amazon ECR
Amazon RDS
Amazon S3
Amazon CloudFront
AWS Systems Manager
Kubernetes & GitOps
Kubernetes
Helm
Argo CD
External Secrets
Network Policies
CI/CD
GitHub Actions
Terraform plan/apply workflows
GitOps deployment model
Security
IAM least privilege
IRSA / pod identity patterns
AWS Secrets Manager
External Secrets
IMDSv2
Private networking
VPC endpoints
ECR image scanning
Repository Structure
terraform/
├── modules/
│   ├── eks/
│   ├── ecr/
│   ├── rds/
│   ├── bastion/
│   └── ui-stack/
│
└── environments/
    ├── dev/
    └── prod/

argocd/
├── bootstrap/
├── projects/
└── applications/

helm/
└── demo-app/

clickhouse/
secrets/
cross-account-ecr/

.github/
└── workflows/

architecture/
docs/
Design Goals

This project demonstrates:

Infrastructure as Code using reusable Terraform modules.
Secure AWS infrastructure design.
Kubernetes platform provisioning with Amazon EKS.
GitHub Actions based CI/CD.
GitOps deployment with Argo CD.
Secret management without storing credentials in Git.
Container image management through Amazon ECR.
Database infrastructure using Amazon RDS.
Private administration through AWS Systems Manager.
Environment separation between development and production.
Security

No real credentials, production secrets, customer configuration,
or private infrastructure details are intended to be stored in this repository.

See SECURITY.md.

Disclaimer

This repository is a portfolio/reference implementation created for
demonstrating cloud and platform engineering practices. It does not
contain proprietary customer infrastructure or credentials.
