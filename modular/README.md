# Terraform AWS Infrastructure Automation

A hands-on Infrastructure as Code (IaC) project that provisions AWS networking infrastructure using Terraform. This repository demonstrates both **non-modular** and **modular** Terraform implementations, with reusable modules, deployment validation, and cost-conscious infrastructure practices.

## Project Objectives

- Automate AWS infrastructure provisioning using Terraform.
- Create and configure a Virtual Private Cloud (VPC).
- Deploy a public subnet with automatic public IP assignment.
- Configure an Internet Gateway.
- Create a public route table and associate it with the subnet.
- Demonstrate reusable Terraform modules.
- Apply infrastructure-as-code best practices.
- Verify deployed AWS resources using Terraform outputs and AWS CLI.

## Architecture

The project contains two implementations:

1. **Non-modular:** Terraform resources defined directly in the root configuration.
2. **Modular:** Infrastructure organized into reusable VPC, subnet, and networking modules.

### Modular architecture

```text
Terraform Root Configuration
          |
          +---- VPC Module
          |       |
          |       +---- AWS VPC
          |
          +---- Subnet Module
          |       |
          |       +---- Public Subnet
          |
          +---- Networking Module
                  |
                  +---- Internet Gateway
                  +---- Public Route Table
                  +---- Default Route
                  +---- Route Table Association
```

## Technology Stack

- AWS
- Terraform
- AWS Provider
- PowerShell
- Git
- GitHub

## AWS Configuration

| Configuration | Value |
|---|---|
| Cloud provider | AWS |
| Region | ap-south-1 (Mumbai) |
| Terraform AWS provider | `~> 6.0` |
| VPC CIDR | `10.1.0.0/16` |
| Public subnet CIDR | `10.1.1.0/24` |
| Availability Zone | `ap-south-1a` |
| Environment | Development |

## Repository Structure

```text
Terraform-AWS-Infrastructure/
|
+-- .gitignore
+-- README.md
|
+-- non-modular/
|   +-- main.tf
|   +-- variables.tf
|   +-- outputs.tf
|   +-- providers.tf
|
+-- modular/
    +-- main.tf
    +-- variables.tf
    +-- outputs.tf
    +-- providers.tf
    +-- versions.tf
    +-- .terraform.lock.hcl
    |
    +-- modules/
        +-- vpc/
        |   +-- main.tf
        |   +-- variables.tf
        |   +-- outputs.tf
        |
        +-- subnet/
        |   +-- main.tf
        |   +-- variables.tf
        |   +-- outputs.tf
        |
        +-- networking/
            +-- main.tf
            +-- variables.tf
            +-- outputs.tf
```

## Modular Implementation

The modular implementation separates infrastructure into reusable components.

### VPC module

Responsible for:
- Creating the AWS VPC.
- Configuring DNS support.
- Configuring DNS hostnames.
- Exposing the VPC ID and CIDR as outputs.

### Subnet module

Responsible for:
- Creating a subnet inside the VPC.
- Configuring the subnet CIDR.
- Selecting the Availability Zone.
- Enabling automatic public IP assignment.

### Networking module

Responsible for:
- Creating an Internet Gateway.
- Attaching it to the VPC.
- Creating a route table.
- Adding the default internet route.
- Associating the route table with the public subnet.

## Deployment Instructions

### Prerequisites

Install and configure:

- Terraform CLI
- AWS CLI
- Git
- An AWS account with permissions to create the required networking resources

Configure AWS credentials securely using an AWS CLI profile or environment-based credentials. Never commit access keys or secret credentials.

Verify installations:

```powershell
terraform -version
aws --version
aws sts get-caller-identity
```

### Deploy the modular implementation

From the repository root:

```powershell
terraform -chdir=modular init
terraform -chdir=modular fmt -recursive
terraform -chdir=modular validate
terraform -chdir=modular plan
terraform -chdir=modular apply
```

Review the plan before approving the apply operation.

### View Terraform outputs

```powershell
terraform -chdir=modular output
```

Expected outputs include:

- VPC ID
- VPC CIDR
- Public subnet ID
- Internet Gateway ID
- Public route table ID

## Deployment Verification

Verify the VPC:

```powershell
aws ec2 describe-vpcs `
  --filters "Name=cidr-block,Values=10.1.0.0/16" `
  --region ap-south-1
```

Verify the public subnet:

```powershell
aws ec2 describe-subnets `
  --filters "Name=cidr-block,Values=10.1.1.0/24" `
  --region ap-south-1
```

Verify Internet Gateways:

```powershell
aws ec2 describe-internet-gateways `
  --region ap-south-1
```

Verify route tables:

```powershell
aws ec2 describe-route-tables `
  --region ap-south-1
```

## Validation Results

The modular implementation was successfully applied.

- Terraform apply completed successfully.
- Six AWS resources were created.
- VPC and subnet entered the `available` state.
- Internet Gateway attachment was verified.
- Public route table association was verified.
- The local VPC route was active.
- The default route through the Internet Gateway was active.
- A subsequent Terraform plan reported no changes.

## Cost and Security Safeguards

This project intentionally focuses on basic AWS networking.

- No EC2 instances are provisioned.
- No NAT Gateway is provisioned.
- No load balancer is provisioned.
- No RDS database is provisioned.
- Use the AWS Free Tier and available credits responsibly.
- Review AWS billing and Cost Explorer regularly.
- Keep credentials outside the repository.
- Avoid exposing SSH or other management ports to the entire internet.
- Review Terraform plans before applying changes.

**Cost note:** The networking resources in this project generally do not incur hourly resource charges, but applicable data transfer, public IPv4, and other AWS charges may still apply. Always verify current AWS pricing for your account and region.

## Terraform State and Git Security

Terraform state and generated files must not be committed.

The repository `.gitignore` excludes:

- Terraform state files
- Terraform working directories
- Saved Terraform plans
- Variable files containing sensitive values
- Credentials and private keys

The `.terraform.lock.hcl` file is intentionally retained in Git to record provider dependency selections.

## Cleanup

When you no longer need the modular infrastructure, review the destruction plan and confirm that the configuration points to the intended resources.

```powershell
terraform -chdir=modular plan -destroy
terraform -chdir=modular destroy
```

**Warning:** Destroying infrastructure is irreversible. Confirm the resources and AWS account before approving the operation. This command targets the modular configuration only.

## Future Enhancements

- Private subnet architecture
- NAT Gateway with explicit cost controls
- Security Groups and Network ACLs
- EC2 deployment
- Application Load Balancer
- Auto Scaling
- Remote Terraform state using S3 and state locking
- Terraform CI/CD using GitHub Actions
- Terraform security scanning using TFLint and Checkov

## Learning Outcomes

Through this project, I practiced:

- Infrastructure as Code using Terraform.
- AWS VPC networking.
- Terraform variables, outputs, and providers.
- Reusable Terraform modules.
- Terraform initialization, planning, validation, and deployment.
- AWS CLI resource verification.
- Git version control and repository security.

## Author

Manasa

**Project:** Terraform AWS Infrastructure Automation
**Cloud:** AWS
**IaC:** Terraform