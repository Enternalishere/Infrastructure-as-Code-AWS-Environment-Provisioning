# AWS Infrastructure with Terraform

This Terraform project provisions a small, real AWS environment with:
- VPC with public and private subnets
- EC2 instance with Docker installed
- Application Load Balancer
- PostgreSQL RDS instance
- IAM role for CloudWatch Logs access

## Architecture Diagram

```
                         ┌─────────────────────────────────────────┐
                         │           Internet                    │
                         └──────────────────┬────────────────────────┘
                                    │
                                    ▼
                         ┌───────────────────────────────────┐
                         │    Application Load Balancer        │
                         │   (Public Subnets)          │
                         └─────────────────┬───────────────────┘
                                   │
                                   ▼
                         ┌───────────────────────────────┐
                         │     EC2 Instance             │
                         │   (Public Subnet 0)       │
                         │  Docker + Nginx        │
                         └─────────────────┬───────────────┘
                                   │
                                   ▼
                         ┌───────────────────────────────┐
                         │  PostgreSQL RDS         │
                         │   (Private Subnet)        │
                         └───────────────────────────────┘
```

## Getting Started

### Prerequisites
- Terraform installed
- AWS account
- AWS credentials configured (via `~/.aws/credentials`, environment variables, or AWS CLI

### Instructions

1. Initialize Terraform:
```bash
terraform init
```

2. Review the execution plan:
```bash
terraform plan
```

3. Apply the configuration:
```bash
terraform apply
```

4. When you're done, destroy the resources:
```bash
terraform destroy
```

## AWS Free Tier Notes
This configuration is designed to stay within the AWS Free Tier for eligible accounts:
- EC2: t2.micro instance (free for 750 hours/month)
- RDS: db.t3.micro instance (free for 750 hours/month) with 20GB storage
- VPC, ALB, IGW: always free
- CloudWatch Logs: free for first 5GB/month

**Note**: Always monitor your AWS billing to avoid unexpected charges!**
