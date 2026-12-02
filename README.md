
# Terraform AWS Infrastructure Automation

A hands-on Infrastructure as Code (IaC) project that provisions AWS networking infrastructure using Terraform.

## Project Overview

This project demonstrates how to automate AWS VPC networking using reusable, version-controlled Terraform configuration.

### Technology Stack

- AWS
- Terraform
- AWS Provider
- Git and GitHub
- Windows PowerShell

## Architecture

```text
                    Internet
                       |
                Internet Gateway
                       |
                Public Route Table
                       |
                 Public Subnet
                  10.0.1.0/24
                       |
                  AWS VPC
                  10.0.0.0/16
                  ap-south-1
```

## Infrastructure Components

| Resource | Configuration |
|---|---|
| AWS Region | ap-south-1 |
| VPC CIDR | 10.0.0.0/16 |
| Public Subnet CIDR | 10.0.1.0/24 |
| Internet Gateway | Configured |
| Public Route Table | Configured |
| Internet Route | 0.0.0.0/0 |
| Public IP Assignment | Enabled |

## Project Structure

```text
Terraform-AWS-Infrastructure/
│
├── README.md
│
└── non-modular/
    ├── .gitignore
    ├── .terraform.lock.hcl
    ├── versions.tf
    ├── providers.tf
    ├── variables.tf
    ├── main.tf
    └── outputs.tf
```

## Prerequisites

- AWS account
- Terraform CLI >= 1.6.0
- AWS CLI
- Git
- AWS IAM permissions for the required VPC networking operations

Configure AWS credentials using a secure method such as AWS CLI profiles. Never commit credentials or access keys.

## Deployment Instructions

Navigate to the implementation directory:

```powershell
cd non-modular
```

Initialize Terraform:

```powershell
terraform init
```

Format configuration:

```powershell
terraform fmt -recursive
```

Validate configuration:

```powershell
terraform validate
```

Review the execution plan:

```powershell
terraform plan
```

Apply only after reviewing the plan:

```powershell
terraform apply
```

Display infrastructure outputs:

```powershell
terraform output
```

Verify deployed AWS subnets:

```powershell
aws ec2 describe-subnets --region ap-south-1
```

## Validation

The deployment was verified using:

- `terraform validate`
- `terraform plan` reporting no changes after deployment
- `terraform output`
- AWS CLI subnet inspection
- Public IP assignment verification

## Cost and Security Considerations

- No EC2 instances, NAT Gateways, load balancers or databases are provisioned in this implementation.
- VPC, subnet, route table and Internet Gateway creation generally do not incur hourly charges; always verify current AWS pricing.
- No public IPv4 address is allocated merely by enabling subnet auto-assignment.
- Review AWS billing and Free Tier usage regularly.
- Use least-privilege IAM permissions.
- Do not commit Terraform state, plan files, private keys or credentials.
- Keep Terraform state secure.

## Cleanup

When the infrastructure is no longer needed, review the destruction plan:

```powershell
terraform plan -destroy
```

If the plan contains only resources belonging to this project and you are ready to remove them:

```powershell
terraform destroy
```

## Future Enhancements

- Modular Terraform architecture
- Private and public subnet design
- Multiple Availability Zones
- Security groups and network ACLs
- EC2 deployment
- Remote Terraform state with S3 and state locking
- CI/CD integration with GitHub Actions
- Infrastructure security scanning

## Author

DevOps and Cloud Infrastructure Portfolio Project

**Focus:** Infrastructure as Code | AWS | Terraform | Automation
