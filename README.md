# 🌩️ AWS Infrastructure with Terraform Modules

[![Terraform](https://img.shields.io/badge/Terraform-1.5+-623CE4?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-Cloud-orange?style=for-the-badge&logo=amazonaws&logoColor=white)](https://aws.amazon.com/)
[![IaC](https://img.shields.io/badge/IaC-Best%20Practices-blue?style=for-the-badge)](https://www.terraform.io/docs/language/modules/develop/index.html)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)

A production-ready Infrastructure-as-Code (IaC) project that deploys a complete AWS environment using Terraform modules. This setup demonstrates best practices for building scalable, maintainable, and reusable cloud infrastructure.

## 📋 Table of Contents

- [Overview](#-overview)
- [Architecture](#-architecture)
- [Features](#-features)
- [Prerequisites](#-prerequisites)
- [Quick Start](#-quick-start)
- [Project Structure](#-project-structure)
- [Module Details](#-module-details)
- [Configuration](#-configuration)
- [Outputs](#-outputs)
- [Security Best Practices](#-security-best-practices)
- [Cost Estimation](#-cost-estimation)
- [Troubleshooting](#-troubleshooting)
- [Contributing](#-contributing)
- [License](#-license)

## 📘 Overview

This project provisions a complete AWS infrastructure stack including:

- **VPC** with public and private subnets across multiple availability zones
- **EC2 instances** in public subnets for application servers
- **RDS PostgreSQL database** in private subnets for data persistence
- **Security groups** with proper network isolation
- **Internet Gateway** for public internet access

Perfect for:

- Learning advanced Terraform module patterns
- Production-grade web application hosting
- Portfolio projects and technical interviews
- Team infrastructure standards and templates

## 🏗️ Architecture

![AWS Architecture Diagram](aws_architecture.png)

The infrastructure follows AWS best practices with a multi-tier architecture:

```
Internet
    ↓
Internet Gateway
    ↓
VPC (10.0.0.0/16)
    ├── Public Subnets
    │   ├── EC2 Instance 1
    │   └── EC2 Instance 2
    └── Private Subnets
        └── RDS PostgreSQL
```

### Architecture Components

| Component        | Purpose                       | Placement       |
| ---------------- | ----------------------------- | --------------- |
| VPC              | Network isolation             | AWS Region      |
| Public Subnets   | Internet-facing resources     | Multiple AZs    |
| Private Subnets  | Database and backend services | Multiple AZs    |
| Internet Gateway | Public internet connectivity  | VPC level       |
| EC2 Instances    | Application/web servers       | Public subnets  |
| RDS PostgreSQL   | Managed database              | Private subnets |
| Security Groups  | Network access control        | All resources   |

## ✨ Features

- **Modular Design**: Each component (VPC, EC2, RDS) is a reusable module
- **Multi-AZ Deployment**: High availability across availability zones
- **Security First**: Private subnets for databases, restrictive security groups
- **Scalable**: Easy to extend with additional modules
- **State Management Ready**: Configured for remote state with S3 backend
- **Production Ready**: Follows AWS Well-Architected Framework
- **Cost Optimized**: Uses t3.micro instances and db.t3.micro for RDS

## 🔧 Prerequisites

Before you begin, ensure you have:

### Required Tools

```bash
# Terraform
terraform --version  # Should be 1.5.0 or higher

# AWS CLI
aws --version

# Git
git --version
```

### AWS Setup

1. **AWS Account** with appropriate permissions
2. **IAM User** with programmatic access
3. **Required IAM Permissions**:
   - EC2: Full access
   - VPC: Full access
   - RDS: Full access
   - IAM: PassRole (for EC2 instance profiles)

### Configure AWS Credentials

```bash
# Option 1: AWS CLI
aws configure

# Option 2: Environment Variables
export AWS_ACCESS_KEY_ID="your-access-key"
export AWS_SECRET_ACCESS_KEY="your-secret-key"
export AWS_DEFAULT_REGION="us-east-1"

# Verify configuration
aws sts get-caller-identity
```

## 🚀 Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/John095/tf-vpc-ec2-rds.git
cd tf-vpc-ec2-rds
```

### 2. Create Configuration File

Create a `terraform.tfvars` file with your variables:

```hcl
# AWS Region
aws_region = "us-east-1"

# EC2 Configuration
instance_type = "t3.micro"
ami_id        = "ami-0c55b159cbfafe1f0"  # Amazon Linux 2 in us-east-1

# RDS Configuration
db_instance_class = "db.t3.micro"
db_name          = "myappdb"
db_username      = "admin"
db_password      = "YourSecurePassword123!"  # Change this!

# Project Tags
project_name = "my-terraform-project"
environment  = "development"
```

⚠️ **Important**: Add `terraform.tfvars` to `.gitignore` to prevent committing sensitive data.

### 3. Initialize Terraform

```bash
terraform init
```

This command:

- Downloads required providers (AWS)
- Initializes backend configuration
- Prepares modules for use

### 4. Review the Plan

```bash
terraform plan
```

Review the resources that will be created. You should see:

- 1 VPC
- 4 Subnets (2 public, 2 private)
- 1 Internet Gateway
- 2 EC2 instances
- 1 RDS instance
- Security groups and route tables

### 5. Deploy Infrastructure

```bash
terraform apply
```

Type `yes` when prompted. Deployment typically takes 5-10 minutes.

### 6. Verify Deployment

```bash
# Get outputs
terraform output

# Test EC2 access
ssh -i your-key.pem ec2-user@$(terraform output -raw ec2_public_ip_1)

# Test RDS connectivity (from EC2)
psql -h $(terraform output -raw rds_endpoint) -U admin -d myappdb
```

## 📁 Project Structure

```
tf-vpc-ec2-rds/
├── main.tf                  # Root module configuration
├── variables.tf             # Input variables
├── outputs.tf               # Output values
├── terraform.tfvars         # Variable values (DO NOT COMMIT)
├── .gitignore              # Git ignore rules
├── arch-diagram.py         # Architecture diagram generator
├── aws_architecture.png    # Generated architecture diagram
│
├── modules/
│   ├── vpc/
│   │   ├── main.tf         # VPC, subnets, IGW, route tables
│   │   ├── variables.tf    # VPC module inputs
│   │   ├── outputs.tf      # VPC module outputs
│   │   └── README.md       # VPC module documentation
│   │
│   ├── ec2/
│   │   ├── main.tf         # EC2 instances and security groups
│   │   ├── variables.tf    # EC2 module inputs
│   │   ├── outputs.tf      # EC2 module outputs
│   │   └── README.md       # EC2 module documentation
│   │
│   └── rds/
│       ├── main.tf         # RDS instance and subnet group
│       ├── variables.tf    # RDS module inputs
│       ├── outputs.tf      # RDS module outputs
│       └── README.md       # RDS module documentation
│
└── README.md               # This file
```

## 🧩 Module Details

### VPC Module (`modules/vpc/`)

Creates the networking foundation:

**Resources Created:**

- VPC with custom CIDR block
- 2 Public subnets (10.0.1.0/24, 10.0.2.0/24)
- 2 Private subnets (10.0.3.0/24, 10.0.4.0/24)
- Internet Gateway
- Route tables and associations
- Default security group

**Key Outputs:**

- `vpc_id` - VPC identifier
- `public_subnet_ids` - List of public subnet IDs
- `private_subnet_ids` - List of private subnet IDs
- `default_security_group_id` - Default SG ID

### EC2 Module (`modules/ec2/`)

Provisions compute resources:

**Resources Created:**

- 2 EC2 instances in public subnets
- Security group allowing SSH (port 22) and HTTP (port 80)
- Public IP addresses

**Key Outputs:**

- `instance_ids` - List of EC2 instance IDs
- `public_ips` - Public IP addresses
- `private_ips` - Private IP addresses

### RDS Module (`modules/rds/`)

Sets up managed PostgreSQL database:

**Resources Created:**

- RDS DB subnet group
- PostgreSQL RDS instance (db.t3.micro)
- Security group allowing PostgreSQL (port 5432)
- Automated backups enabled

**Key Outputs:**

- `rds_endpoint` - Database connection endpoint
- `rds_port` - Database port
- `db_name` - Database name

## ⚙️ Configuration

### Essential Variables

| Variable        | Description              | Default       | Required |
| --------------- | ------------------------ | ------------- | -------- |
| `aws_region`    | AWS region for resources | `us-east-1`   | Yes      |
| `vpc_cidr`      | VPC CIDR block           | `10.0.0.0/16` | No       |
| `instance_type` | EC2 instance type        | `t3.micro`    | No       |
| `db_password`   | RDS master password      | -             | Yes      |
| `db_username`   | RDS master username      | `admin`       | No       |
| `environment`   | Environment tag          | `dev`         | No       |

### Advanced Configuration

```hcl
# Custom VPC CIDR
vpc_cidr = "172.31.0.0/16"

# Different instance types
instance_type = "t3.small"
db_instance_class = "db.t3.small"

# Enable deletion protection
enable_deletion_protection = true

# Custom tags
tags = {
  Project     = "MyApp"
  Environment = "Production"
  ManagedBy   = "Terraform"
}
```

## 📤 Outputs

After successful deployment, Terraform provides:

```bash
# View all outputs
terraform output

# Specific output
terraform output ec2_public_ips
terraform output rds_endpoint
```

### Available Outputs

```hcl
Outputs:

ec2_public_ips = [
  "54.210.123.45",
  "34.201.67.89"
]

ec2_instance_ids = [
  "i-0abc123def456ghi7",
  "i-0xyz789abc012def3"
]

rds_endpoint = "mydb.c123456789.us-east-1.rds.amazonaws.com:5432"

vpc_id = "vpc-0a1b2c3d4e5f6g7h8"
```

## 🔐 Security Best Practices

### 1. Database Credentials

**Never commit credentials to Git!**

```bash
# Add to .gitignore
echo "terraform.tfvars" >> .gitignore
echo "*.tfstate*" >> .gitignore
echo ".terraform/" >> .gitignore
```

**For Production**: Use AWS Secrets Manager

```hcl
data "aws_secretsmanager_secret_version" "db_password" {
  secret_id = "prod/db/password"
}

module "rds" {
  source      = "./modules/rds"
  db_password = data.aws_secretsmanager_secret_version.db_password.secret_string
}
```

### 2. SSH Key Management

Generate and use SSH keys:

```bash
# Generate key pair
ssh-keygen -t rsa -b 4096 -f ~/.ssh/terraform-key

# Add public key to EC2 module
resource "aws_key_pair" "deployer" {
  key_name   = "terraform-key"
  public_key = file("~/.ssh/terraform-key.pub")
}
```

### 3. Security Group Rules

Current configuration allows:

- SSH (22) from anywhere → **Change to your IP only**
- PostgreSQL (5432) from VPC only → ✅ Secure

**Restrict SSH access:**

```hcl
ingress {
  from_port   = 22
  to_port     = 22
  protocol    = "tcp"
  cidr_blocks = ["YOUR_IP/32"]  # Replace with your IP
}
```

### 4. Enable Encryption

```hcl
# RDS encryption
storage_encrypted = true
kms_key_id       = aws_kms_key.rds.arn

# EBS encryption
ebs_block_device {
  encrypted = true
}
```

## 💰 Cost Estimation

Approximate monthly costs (us-east-1):

| Resource           | Configuration | Estimated Cost |
| ------------------ | ------------- | -------------- |
| EC2 (t3.micro) × 2 | On-Demand     | ~$15/month     |
| RDS (db.t3.micro)  | Single-AZ     | ~$15/month     |
| EBS Storage        | 20 GB GP3     | ~$2/month      |
| Data Transfer      | First 100GB   | Free           |
| **Total**          |               | **~$32/month** |

💡 **Cost Optimization Tips:**

- Use Reserved Instances for production (40-60% savings)
- Stop non-production resources when not in use
- Use Auto Scaling to match demand
- Enable AWS Cost Explorer

## 🔍 Troubleshooting

### Common Issues

**1. Authentication Error**

```
Error: error configuring Terraform AWS Provider: no valid credential sources
```

**Solution**: Configure AWS credentials with `aws configure`

**2. Resource Already Exists**

```
Error: VPC already exists
```

**Solution**: Import existing resources or use different names

**3. Insufficient Permissions**

```
Error: UnauthorizedOperation: You are not authorized to perform this operation
```

**Solution**: Ensure IAM user has required permissions

**4. State Lock Error**

```
Error: Error acquiring the state lock
```

**Solution**:

```bash
terraform force-unlock LOCK_ID
```

### Debug Mode

```bash
# Enable detailed logging
export TF_LOG=DEBUG
terraform apply

# Save logs to file
terraform apply 2>&1 | tee terraform.log
```

### Validation

```bash
# Validate configuration
terraform validate

# Format code
terraform fmt -recursive

# Check for issues
terraform plan -out=tfplan
```

## 🧹 Cleanup

To destroy all resources:

```bash
# Review what will be destroyed
terraform plan -destroy

# Destroy infrastructure
terraform destroy

# Confirm with: yes
```

⚠️ **Warning**: This will permanently delete all resources. Make sure you have backups of any important data.

## 🔄 CI/CD Integration

### GitHub Actions Example

```yaml
name: Terraform Deploy

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  terraform:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Setup Terraform
        uses: hashicorp/setup-terraform@v2

      - name: Terraform Init
        run: terraform init
        env:
          AWS_ACCESS_KEY_ID: ${{ secrets.AWS_ACCESS_KEY_ID }}
          AWS_SECRET_ACCESS_KEY: ${{ secrets.AWS_SECRET_ACCESS_KEY }}

      - name: Terraform Plan
        run: terraform plan

      - name: Terraform Apply
        if: github.ref == 'refs/heads/main'
        run: terraform apply -auto-approve
```

## 🚀 Future Enhancements

Potential additions to this project:

- [ ] **Application Load Balancer** for distributing traffic
- [ ] **Auto Scaling Group** for automatic scaling
- [ ] **CloudWatch** monitoring and alarms
- [ ] **S3 + CloudFront** for static content delivery
- [ ] **EKS cluster** for containerized workloads
- [ ] **Bastion host** for secure SSH access
- [ ] **VPN** or **AWS PrivateLink** for secure connectivity
- [ ] **Terraform Cloud** remote state backend
- [ ] **AWS Systems Manager** for instance management
- [ ] **Multi-region** deployment support

## 📚 Additional Resources

- [Terraform AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS VPC Best Practices](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-security-best-practices.html)
- [Terraform Module Development](https://www.terraform.io/docs/language/modules/develop/index.html)
- [AWS Well-Architected Framework](https://aws.amazon.com/architecture/well-architected/)

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👤 Author

**John095**

- GitHub: [@John095](https://github.com/John095)
- Repository: [tf-vpc-ec2-rds](https://github.com/John095/tf-vpc-ec2-rds)

## 🙏 Acknowledgments

- HashiCorp for Terraform
- AWS for comprehensive documentation
- The open-source community for inspiration

---

⭐ **If you find this project useful, please consider giving it a star!**

📧 **Questions?** Open an issue or reach out through GitHub discussions.
