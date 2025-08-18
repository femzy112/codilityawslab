#!/bin/bash

# Terraform Infrastructure Destroy Script
# This script will destroy all AWS resources created by Terraform

echo "🚨 WARNING: This will destroy ALL infrastructure resources!"
echo "📋 Resources that will be destroyed:"
echo "   - VPC and all subnets"
echo "   - Internet Gateway and NAT Gateway"
echo "   - VPC Endpoints (S3, SQS)"
echo "   - S3 Bucket and all contents"
echo "   - SQS Queues (main and dead-letter)"
echo "   - CloudWatch Alarms"
echo "   - Security Groups and Route Tables"
echo ""

read -p "Are you sure you want to continue? Type 'DESTROY' to confirm: " confirm

if [ "$confirm" != "DESTROY" ]; then
    echo "❌ Destroy cancelled."
    exit 1
fi

echo "🗑️ Starting infrastructure destruction..."

# Initialize Terraform
echo "📦 Initializing Terraform..."
terraform init

# Destroy infrastructure
echo "💥 Destroying infrastructure..."
terraform destroy -var-file="environments/dev.tfvars" -auto-approve

echo "✅ Infrastructure destruction completed!"
echo "💡 Remember to clean up any manual resources if needed."
