# Deployment Guide

## Project Overview

This project provisions infrastructure as code using Terraform.

Infrastructure includes:

* VPC
* Public and Private Subnets
* NAT Gateway
* Route Tables
* Security Groups
* EC2 Web Server
* Application Load Balancer
* RDS MySQL
* S3 Storage
* IAM Roles
* CloudWatch Monitoring
* Open Policy Agent (OPA)

---

# Prerequisites

Install the following tools before deployment:

* AWS CLI
* Terraform
* Git
* Open Policy Agent (OPA)

---

# Configure AWS CLI

Run:

```bash
aws configure
```

Provide:

* AWS Access Key
* AWS Secret Key
* Region
* Output format

---

# Clone Repository

```bash
git clone <repository-url>
cd terraform-aws-iac-project
```

---

# Initialize Terraform

Navigate to environment directory:

```bash
cd environments/dev
```

Run:

```bash
terraform init
```

---

# Validate Terraform

```bash
terraform validate
```

---

# Terraform Plan

```bash
terraform plan
```

---

# Deploy Infrastructure

```bash
terraform apply
```

Type:

```bash
yes
```

---

# Verify Infrastructure

After deployment verify:

* EC2 Instance
* ALB
* RDS
* S3 Bucket
* CloudWatch Alarm
* IAM Roles

from AWS Console.

---

# Test ALB

Get ALB DNS:

```bash
terraform output
```

Open browser:

```bash
http://ALB_DNS_NAME
```

Expected:

```text
Welcome to nginx!
```

---

# OPA Policy Validation

Run:

```bash
opa eval --input test-input.json --data policies "data.terraform.policies.deny"
```

---

# Destroy Infrastructure

To remove infrastructure:

```bash
terraform destroy
```

---

# Security Features

* Encrypted S3 bucket
* Private RDS deployment
* IAM role-based access
* Security group restrictions
* ALB architecture
* CloudWatch monitoring
* OPA policy enforcement

---

# CI/CD

GitHub Actions workflow validates:

* Terraform formatting
* Terraform validation
* Terraform planning
* OPA policy checks

