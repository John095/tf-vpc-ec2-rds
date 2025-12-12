terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# -----------------------------
# VPC Module
# -----------------------------
module "vpc" {
  source = "./modules/vpc"

  vpc_cidr_block     = "10.0.0.0/16"
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]
}

# -----------------------------
# EC2 Module
# -----------------------------
module "ec2" {
  source = "./modules/ec2"

  subnet_id         = module.vpc.public_subnets[0]
  vpc_security_group_ids = [module.vpc.default_sg_id]
  instance_count    = 2
  instance_type     = var.instance_type
}

# -----------------------------
# RDS Module
# -----------------------------
module "rds" {
  source = "./modules/rds"

  db_name              = "appdb"
  username             = "admin"
  password             = var.db_password
  subnet_ids           = module.vpc.private_subnets
  security_group_id    = module.vpc.default_sg_id
}
