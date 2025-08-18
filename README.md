# Enterprise AWS Infrastructure with CI/CD Pipeline

## 🚀 Deployment Status
- **Last Deployed**: Ready for CI/CD deployment
- **Pipeline**: GitHub Actions
- **Environment**: Production-ready

## 🏗️ Architecture Overview

This project deploys an enterprise-grade AWS infrastructure with the following components:

### **Networking Layer**
- **VPC**: Custom CIDR with public/private subnets across 2 AZs
- **Internet Gateway**: For public internet access
- **NAT Gateway**: For private subnet internet access
- **VPC Endpoints**: S3 and SQS for secure AWS service access
- **Security Groups**: Stateful firewall rules
- **Route Tables**: Proper traffic routing

### **Storage Layer**
- **S3 Bucket**: Versioned, encrypted, with bucket notifications
- **Bucket Policy**: Secure access controls

### **Messaging Layer**
- **SQS Queue**: Main queue with dead-letter queue
- **Queue Policy**: Secure message handling

### **Monitoring Layer**
- **CloudWatch Alarms**: Queue depth monitoring
- **Metric Alarms**: Proactive alerting

## 📁 Project Structure

```
codility/
├── .github/workflows/terraform.yml  # CI/CD Pipeline
├── environments/
│   └── dev.tfvars                   # Environment variables
├── modules/                         # Infrastructure modules
│   ├── vpc.tf                      # Networking
│   ├── storage.tf                   # S3 bucket
│   ├── messaging.tf                 # SQS queues
│   ├── monitoring.tf                # CloudWatch alarms
│   ├── variables.tf                 # Module variables
│   └── outputs.tf                   # Module outputs
├── main.tf                          # Root configuration
├── variables.tf                     # Global variables
├── outputs.tf                       # Global outputs
├── providers.tf                     # Provider configuration
└── README.md                        # This file
```

## 🚀 Quick Start

### **Prerequisites**
- AWS Account with appropriate permissions
- GitHub repository with AWS secrets configured

### **Deployment**
1. **Push to main branch** - Pipeline automatically triggers
2. **Monitor GitHub Actions** - Check deployment progress
3. **Verify in AWS Console** - Confirm resources created

### **AWS Secrets Required**
- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`
- `AWS_REGION`

## 🔧 Environment Management

### **Development Environment**
- **File**: `environments/dev.tfvars`
- **Region**: us-east-1
- **Environment**: dev

### **Production Environment**
- Create `environments/prod.tfvars` for production settings

## 💰 Cost Optimization

### **Current Setup**
- **NAT Gateway**: ~$45/month (consider NAT Instance for dev)
- **VPC Endpoints**: ~$7/month
- **S3/SQS**: Pay-per-use

### **Cost Reduction Options**
- Use NAT Instance instead of NAT Gateway for dev
- Remove VPC Endpoints for non-critical workloads
- Implement S3 lifecycle policies

## 🔒 Security Features

### **Network Security**
- Private subnets for sensitive resources
- Security groups with least privilege
- VPC endpoints for secure AWS service access

### **Data Security**
- S3 server-side encryption
- SQS encryption in transit
- IAM least privilege policies

### **Monitoring**
- CloudWatch alarms for queue depth
- S3 bucket versioning for data protection

## 📊 Monitoring & Alerting

### **CloudWatch Alarms**
- **SQS Queue Depth**: Alerts when queue has >10 messages
- **Custom Metrics**: Extensible for additional monitoring

### **Logging**
- CloudTrail for API activity
- S3 access logs (configurable)

## 🛠️ Customization

### **Adding New Resources**
1. Create new module in `modules/`
2. Add variables to `modules/variables.tf`
3. Add outputs to `modules/outputs.tf`
4. Update root `main.tf`

### **Environment Variables**
- Modify `environments/*.tfvars` files
- Add new environments as needed

## 🤝 Contributing

1. Create feature branch
2. Make changes
3. Test locally with `terraform plan`
4. Create pull request
5. Pipeline validates and deploys

## 📚 Learning Resources

- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS VPC Best Practices](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-security-best-practices.html)
- [GitHub Actions for Terraform](https://docs.github.com/en/actions/guides/using-terraform-with-github-actions)

## 📄 License

This project is for educational and demonstration purposes.
