output "ec2_public_ips" {
  description = "Public IPs of EC2 instances"
  value       = module.ec2.public_ips
}

output "rds_endpoint" {
  value       = module.rds.db_endpoint
  description = "RDS endpoint"
}

output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}