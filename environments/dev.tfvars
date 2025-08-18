# Development Environment Variables

environment = "dev"
aws_region  = "us-east-1"

# VPC Configuration
vpc_cidr             = "10.0.0.0/16"
availability_zones   = ["us-east-1a", "us-east-1b"]
public_subnet_cidr   = "10.0.100.0/24"
private_subnet_cidrs = ["10.0.1.0/24", "10.0.2.0/24"]

# Storage Configuration
bucket_name = "upload-bucket-dev"

# Messaging Configuration
queue_name = "upload-queue-dev"

# Common Tags
common_tags = {
  Environment = "dev"
  Project     = "terraform-advanced"
  CostCenter  = "learning"
  ManagedBy   = "terraform"
}
