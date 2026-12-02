provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project      = "Terraform-AWS-Infrastructure"
      Environment  = "dev"
      ManagedBy    = "Terraform"
      Architecture = "modular"
    }
  }
}