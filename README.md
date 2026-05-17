# Infrastructure-As-Code Using Terraform Project

## Project Overview

This project provisions infrastructure as code using Terraform with modular Infrastructure as Code principles.

The infrastructure includes:

- VPC with public and private subnets
- Internet Gateway and NAT Gateway
- Route Tables
- Security Groups
- EC2 Web Server with NGINX
- Application Load Balancer
- RDS MySQL Database
- S3 Storage
- IAM Roles
- CloudWatch Monitoring
- Policy-as-Code using Open Policy Agent (OPA)

---

# Architecture

Internet
↓
Application Load Balancer
↓
EC2 Web Server
↓
RDS MySQL Database
↓
S3 Storage

---

# Technologies Used

- AWS
- Terraform
- Open Policy Agent (OPA)
- GitHub Actions
- CloudWatch
- IAM
- EC2
- RDS
- S3
- ALB

---

# Project Structure

```bash
terraform-iac-project/
│
├── environments/
│   └── dev/
│       ├── backend.tf
│       ├── main.tf
│       ├── variables.tf
│       ├── terraform.tfvars
│       └── outputs.tf
│
├── modules/
│   ├── network/
│   ├── security/
│   ├── compute/
│   ├── loadbalancer/
│   ├── database/
│   ├── storage/
│   ├── iam/
│   └── monitoring/
│
├── policies/
│   ├── ec2.rego
│   ├── s3.rego
│   ├── rds.rego
│   └── README.md
│
├── .gitignore
├── README.md
└── test-input.json

```

# Deployment Steps

1. Clone repository
2. Configure AWS credentials
3. Initialize Terraform
4. Run Terraform plan
5. Apply Terraform configuration

```bash
terraform init
terraform plan
terraform apply
```

# OPA Policy Validation

```bash
opa eval --input test-input.json --data policies "data.terraform.policies.deny"
```

# Security Features

- Private RDS deployment
- S3 encryption enabled
- IAM roles used instead of access keys
- ALB-based architecture
- Security group restrictions
- CloudWatch monitoring
- OPA policy validation

# Future Improvements

- Auto Scaling Group
- HTTPS with ACM
- Route53
- WAF Integration
- ECS/Kubernetes Deployment