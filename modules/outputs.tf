# Module Outputs

# VPC Outputs
output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "VPC CIDR block"
  value       = aws_vpc.main.cidr_block
}

output "public_subnet_id" {
  description = "Public subnet ID"
  value       = aws_subnet.public.id
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = aws_subnet.private[*].id
}

output "nat_gateway_id" {
  description = "NAT Gateway ID"
  value       = aws_nat_gateway.main.id
}

output "vpc_endpoints" {
  description = "VPC Endpoints"
  value = {
    s3  = aws_vpc_endpoint.s3.id
    sqs = aws_vpc_endpoint.sqs.id
  }
}

# Storage Outputs
output "s3_bucket_name" {
  description = "S3 bucket name"
  value       = aws_s3_bucket.main.bucket
}

output "s3_bucket_arn" {
  description = "S3 bucket ARN"
  value       = aws_s3_bucket.main.arn
}

# Messaging Outputs
output "sqs_queue_name" {
  description = "SQS queue name"
  value       = aws_sqs_queue.main.name
}

output "sqs_queue_arn" {
  description = "SQS queue ARN"
  value       = aws_sqs_queue.main.arn
}

output "sqs_queue_url" {
  description = "SQS queue URL"
  value       = aws_sqs_queue.main.url
}

output "dead_letter_queue_arn" {
  description = "Dead letter queue ARN"
  value       = aws_sqs_queue.dead_letter.arn
}

# Monitoring Outputs
output "cloudwatch_alarm_arn" {
  description = "CloudWatch alarm ARN"
  value       = aws_cloudwatch_metric_alarm.sqs_messages.arn
}
