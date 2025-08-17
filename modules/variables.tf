# Module Variables

# VPC Variables
variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "availability_zones" {
  description = "Availability zones"
  type        = list(string)
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR"
  type        = string
}

variable "private_subnet_cidrs" {
  description = "Private subnet CIDRs"
  type        = list(string)
}

# Storage Variables
variable "bucket_name" {
  description = "S3 bucket name"
  type        = string
}

variable "sqs_queue_arn" {
  description = "SQS queue ARN for notifications"
  type        = string
}

# Messaging Variables
variable "queue_name" {
  description = "SQS queue name"
  type        = string
}

variable "s3_bucket_arn" {
  description = "S3 bucket ARN for policy"
  type        = string
}

variable "aws_account_id" {
  description = "AWS account ID"
  type        = string
}

# Monitoring Variables
variable "sqs_queue_name" {
  description = "SQS queue name for monitoring"
  type        = string
}

# Common Variables
variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "common_tags" {
  description = "Common tags"
  type        = map(string)
}
