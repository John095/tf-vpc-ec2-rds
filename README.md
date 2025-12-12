🌩️ Terraform AWS Modular Infrastructure

A production-style Infrastructure-as-Code (IaC) setup using Terraform modules to deploy a VPC, EC2 instances, and an RDS PostgreSQL database in AWS.

⭐ Badges

<p align="left"> <img src="https://img.shields.io/badge/Terraform-1.5+-623CE4?style=for-the-badge&logo=terraform&logoColor=white" /> <img src="https://img.shields.io/badge/AWS-Cloud-orange?style=for-the-badge&logo=amazonaws&logoColor=white" /> <img src="https://img.shields.io/badge/IaC-Best%20Practices-blue?style=for-the-badge" /> <img src="https://img.shields.io/badge/Modules-Reusable-success?style=for-the-badge" /> <img src="https://img.shields.io/badge/Status-Active-brightgreen?style=for-the-badge" /> </p>
📘 Overview

This repository demonstrates a clean, scalable Terraform modular architecture where each major AWS component is isolated into its own module.

The setup deploys:

A full AWS VPC (public + private subnets)

An Internet Gateway

Two EC2 instances in public subnets

A PostgreSQL RDS database in private subnets

Security groups automatically connected

Clean variable inputs & outputs

Ideal for:

Learning advanced Terraform practices

Small-to-medium production workloads

Reusable company IaC standards

Cloud engineering interview projects

🗺️ Architecture Diagram

(Fully compatible with GitHub using Mermaid)

flowchart TD

    subgraph VPC["AWS VPC (10.0.0.0/16)"]
        direction TB

        subgraph PublicSubnets["Public Subnets"]
            EC2A["EC2 Instance 1"]
            EC2B["EC2 Instance 2"]
        end

        subgraph PrivateSubnets["Private Subnets"]
            RDS["RDS PostgreSQL"]
        end

        IGW["Internet Gateway"]

        SG["Default Security Group"]
    end

    Internet((Internet))

    Internet --> IGW
    IGW --> EC2A
    IGW --> EC2B

    EC2A --> SG
    EC2B --> SG
    RDS --> SG

📁 Project Structure
project/
├── main.tf
├── variables.tf
├── outputs.tf
└── modules/
├── vpc/
├── ec2/
└── rds/

Each module handles one responsibility and can be reused anywhere.

🧰 Technologies Used
Tool Purpose
Terraform IaC provisioning
AWS VPC Network foundation
AWS EC2 Compute resources
AWS RDS (PostgreSQL) Managed database
Security Groups Network security
⚙️ Prerequisites

Ensure you have:

Terraform 1.5+

AWS CLI installed + configured

IAM permissions to create EC2, RDS, VPC

Check access:

aws sts get-caller-identity

🚀 Getting Started
1️⃣ Clone the repo
git clone <repository-url>
cd project

2️⃣ Create terraform.tfvars
aws_region = "us-east-1"
instance_type = "t3.micro"
db_password = "YourStrongPassword123!"

⚠️ Add to .gitignore:

terraform.tfvars
_.tfstate
_.tfstate.backup

3️⃣ Initialize Terraform
terraform init

4️⃣ Validate & plan
terraform plan

5️⃣ Deploy!
terraform apply

📡 Outputs

After applying, Terraform outputs:

Public IPs of EC2 instances

RDS endpoint for database connection

Example:

ec2_public_ips = [
"54.210.12.90",
"34.201.88.11"
]

rds_endpoint = "mydb.abcd1234.us-east-1.rds.amazonaws.com"

🔐 Secrets Management (DB Password)
Development → Use terraform.tfvars
Production → Use AWS SSM or Secrets Manager

Example using SSM:

data "aws_ssm_parameter" "db_pw" {
name = "/project/db/password"
}

password = data.aws_ssm_parameter.db_pw.value

🧹 Cleanup / Destroy

To remove all infrastructure:

terraform destroy

📦 Module Descriptions
🏗️ VPC Module

Creates:

VPC

Public subnets

Private subnets

Internet gateway

Security group

🖥️ EC2 Module

Creates:

Multiple EC2 instances

Uses public subnets

Attaches SG

🗄️ RDS Module

Creates:

DB subnet group

PostgreSQL RDS instance

Private-only access

🚀 Future Enhancements (Optional)

I can generate modules for:

ALB + Autoscaling Group

EKS cluster module

CloudFront + S3 hosting

Monitoring (Prometheus/Grafana)

Terraform Cloud backend

GitHub Actions CI/CD pipeline

Secrets Manager integration

Just tell me what you want next.

📝 License

MIT License — free for personal & commercial use.
