# AWS Infrastructure as Code Project using Terraform

## Overview

This project was created to implement Infrastructure as Code (IaC) on AWS using Terraform.  
The goal was to automate the provisioning of core cloud infrastructure components while following modular design, remote state management, and Policy-as-Code practices.

The infrastructure was deployed completely through Terraform without manually creating resources from the AWS Console.

---

# What Was Built

The following AWS resources were provisioned:

### Networking
- VPC
- Public Subnet
- Two Private Subnets
- Internet Gateway
- Route Tables
- Route Table Associations

### Compute
- EC2 Instance

### Storage
- S3 Bucket with:
  - Versioning enabled
  - Server-side encryption enabled

### Database
- RDS MySQL Instance

### Backend Configuration
- Remote Terraform State stored in S3
- DynamoDB table for state locking

### Security & Validation
- Security Groups
- OPA / Conftest Policy Validation

---

# Architecture

```text
                        Internet
                            |
                    Internet Gateway
                            |
                    Public Route Table
                            |
                     Public Subnet
                            |
                        EC2 Instance

---------------------------------------------------

             Private Subnet 1 (us-east-1a)
                            |
                     RDS MySQL Database

             Private Subnet 2 (us-east-1b)

---------------------------------------------------

                    S3 Storage Bucket

---------------------------------------------------

              Terraform Remote Backend
                 ├── S3 State Bucket
                 └── DynamoDB Lock Table
```

---

# Project Structure

```text
iac-aws-project/
│
├── environments/
│   └── dev/
│
├── modules/
│   ├── vpc/
│   ├── security-group/
│   ├── ec2/
│   ├── s3/
│   └── rds/
│
├── policies/
│   ├── ec2.rego
│   ├── s3.rego
│   └── rds.rego
│
├── validate.sh
├── verify.sh
├── README.md
└── .gitignore
```

---

# Terraform Modules

The project was designed using reusable Terraform modules.

| Module | Purpose |
|---|---|
| vpc | Creates networking resources |
| security-group | Configures firewall/security rules |
| ec2 | Deploys EC2 instance |
| s3 | Creates storage bucket |
| rds | Deploys MySQL database |

---

# Remote Backend Setup

Terraform remote backend was configured using:
- AWS S3 bucket for storing Terraform state
- DynamoDB table for state locking

This setup helps avoid state corruption and supports safer infrastructure management.

---

# Policy-as-Code

OPA and Conftest were used to validate Terraform plans before deployment.

Policies implemented:
- Restrict large EC2 instance types
- Ensure S3 bucket tagging
- Prevent public RDS databases

Validation command:

```bash
conftest test tfplan.json --policy ../../policies
```

---

# Validation & Verification Scripts

Run:

## validate.sh

This script verifies deployed AWS resources and Terraform state.

Run:

```bash
./validate.sh
```

---

# Deployment Steps

## Initialize Terraform

```bash
cd environments/dev

terraform init
```

---

## Validate Configuration

```bash
terraform validate
```

---

## Create Terraform Plan

```bash
terraform plan -out=tfplan
```

---

## Run Policy Validation

```bash
terraform show -json tfplan > tfplan.json

conftest test tfplan.json --policy ../../policies
```

---

## Deploy Infrastructure

```bash
terraform apply tfplan
```

---

# Challenges Faced

### RDS Multi-AZ Requirement
While creating the RDS subnet group, AWS required subnets across multiple Availability Zones.

Solution:
- Added a second private subnet in `us-east-1b`

---

### OPA Policy Syntax Issues
The newer OPA version required updated Rego syntax.

Solution:
- Updated policies using:
```rego
deny contains msg if
```

---

# Key Learnings

Through this project, I gained hands-on experience with:
- Terraform modules
- AWS networking
- EC2 and RDS provisioning
- Remote Terraform backend setup
- Policy-as-Code implementation
- Infrastructure validation workflows
- DevOps automation practices

---

# Future Improvements

Possible future enhancements:
- CI/CD integration using GitHub Actions
- ECS or container-based deployment
- Load Balancer integration
- Monitoring with CloudWatch
- Auto Scaling
- Multi-environment support

---

# Cleanup

To avoid AWS charges after testing:

```bash
cd environments/dev

terraform destroy
```

---

# Author

Ankit kumar
