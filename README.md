# 🚀 Enterprise Terraform Infrastructure

**Professional, modular Terraform infrastructure for AWS with CI/CD pipeline**

## 🏗️ Architecture Overview

This project demonstrates **enterprise-grade Terraform practices** with:

- **Modular design** for reusability and maintainability
- **Multi-environment support** (dev, staging, prod)
- **GitHub Actions CI/CD pipeline** for automated deployments
- **Production-ready infrastructure** with VPC, subnets, and security

## 🏛️ Infrastructure Components

### **Networking (VPC Module)**
- **VPC**: Private network with CIDR `10.0.0.0/16`
- **Subnets**: 2 private subnets across AZs, 1 public subnet for NAT Gateway
- **Internet Gateway**: Public internet access
- **NAT Gateway**: Private subnet internet access
- **VPC Endpoints**: Private S3 and SQS access

### **Storage (Storage Module)**
- **S3 Bucket**: File storage with versioning and encryption
- **Bucket Notifications**: S3 to SQS event triggers
- **Security**: Private ACL, server-side encryption

### **Messaging (Messaging Module)**
- **SQS Queue**: Main message queue with dead letter queue
- **Queue Policy**: Secure S3-to-SQS communication
- **Reliability**: Message filtering and retry logic

### **Monitoring (Monitoring Module)**
- **CloudWatch Alarms**: SQS queue depth monitoring
- **Operational Visibility**: Queue performance metrics

## 📁 Project Structure

```
codilityawslab/
├── modules/                    # Reusable Terraform modules
│   ├── vpc.tf                 # Networking infrastructure
│   ├── storage.tf             # S3 and storage resources
│   ├── messaging.tf           # SQS and messaging
│   ├── monitoring.tf          # CloudWatch and monitoring
│   ├── variables.tf           # Module variables
│   └── outputs.tf             # Module outputs
├── environments/               # Environment-specific configurations
│   ├── dev.tfvars             # Development environment
│   ├── staging.tfvars         # Staging environment
│   └── prod.tfvars            # Production environment
├── .github/workflows/          # GitHub Actions CI/CD
│   └── terraform.yml          # Terraform pipeline
├── main.tf                     # Main configuration
├── variables.tf                # Global variables
├── outputs.tf                  # Global outputs
├── providers.tf                # Provider configuration
└── README.md                   # This file
```

## 🚀 Quick Start

### **Prerequisites**
- **Terraform** >= 0.14
- **AWS CLI** configured with appropriate permissions
- **GitHub repository** with AWS secrets configured

### **Local Development**
```bash
# Initialize Terraform
terraform init

# Plan deployment
terraform plan -var-file="environments/dev.tfvars"

# Deploy infrastructure
terraform apply -var-file="environments/dev.tfvars"
```

### **CI/CD Pipeline**
1. **Push to `develop` branch**: Triggers plan and validation
2. **Create Pull Request**: Shows infrastructure changes
3. **Merge to `main`**: Automatically deploys to AWS

## 🔐 AWS Secrets Setup

Configure these secrets in your GitHub repository:

- `AWS_ACCESS_KEY_ID`: AWS access key
- `AWS_SECRET_ACCESS_KEY`: AWS secret key
- `AWS_REGION`: AWS region (default: us-east-1)

## 🌍 Environment Management

### **Development**
- **Purpose**: Testing and development
- **Resources**: Full infrastructure with dev naming
- **Cost**: ~$32/month (NAT Gateway included)

### **Staging**
- **Purpose**: Pre-production testing
- **Resources**: Production-like environment
- **Cost**: ~$32/month

### **Production**
- **Purpose**: Live production workloads
- **Resources**: High-availability setup
- **Cost**: ~$32/month + usage

## 💰 Cost Optimization

### **Current Setup (Enterprise)**
- **NAT Gateway**: $32.40/month
- **VPC Endpoints**: Free
- **Other Resources**: Free tier eligible

### **Cost-Saving Alternatives**
- **NAT Instance**: ~$15/month (50% savings)
- **No NAT**: $0/month (private subnets only)

## 🔒 Security Features

- **Private Subnets**: No direct internet access
- **VPC Endpoints**: Private AWS service access
- **Security Groups**: Restrictive access controls
- **IAM Policies**: Least privilege access
- **Encryption**: S3 server-side encryption

## 📊 Monitoring & Operations

- **CloudWatch Alarms**: Queue depth monitoring
- **Dead Letter Queues**: Failed message handling
- **Resource Tagging**: Cost allocation and management
- **Multi-AZ**: High availability design

## 🛠️ Customization

### **Adding New Environments**
1. Create `environments/new-env.tfvars`
2. Configure environment-specific values
3. Update pipeline if needed

### **Adding New Modules**
1. Create `modules/new-module.tf`
2. Add variables to `modules/variables.tf`
3. Add outputs to `modules/outputs.tf`
4. Reference in `main.tf`

## 🤝 Contributing

1. **Fork** the repository
2. **Create** a feature branch
3. **Make** your changes
4. **Test** with `terraform plan`
5. **Submit** a pull request

## 📚 Learning Resources

- **Terraform Documentation**: https://www.terraform.io/docs
- **AWS VPC Guide**: https://docs.aws.amazon.com/vpc/
- **GitHub Actions**: https://docs.github.com/en/actions

## 🆘 Support

- **Issues**: Create GitHub issues for bugs
- **Discussions**: Use GitHub discussions for questions
- **Documentation**: Check this README first

---

**Built with ❤️ using Terraform and AWS**
