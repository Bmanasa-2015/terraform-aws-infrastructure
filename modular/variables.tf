
variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.1.0.0/16"

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "The VPC CIDR must be a valid IPv4 CIDR block."
  }
}

variable "project_name" {
  description = "Project resource name prefix"
  type        = string
  default     = "terraform-modular"
}

variable "public_subnets" {
  description = "Public subnet configurations keyed by subnet name"

  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))

  default = {
    public_a = {
      cidr_block        = "10.1.1.0/24"
      availability_zone = "ap-south-1a"
    }
    public_b = {
      cidr_block        = "10.1.2.0/24"
      availability_zone = "ap-south-1b"
    }
  }

  validation {
    condition     = length(var.public_subnets) >= 2
    error_message = "Configure at least two public subnets."

  }
  validation {
    condition = alltrue([
      for subnet in values(var.public_subnets) :
      can(cidrhost(subnet.cidr_block, 0))
    ])
    error_message = "Every public subnet must have a valid IPv4 CIDR block."
  }
}

variable "private_subnets" {
  description = "Private subnet configurations keyed by subnet name"

  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))

  default = {
    private_a = {
      cidr_block        = "10.1.11.0/24"
      availability_zone = "ap-south-1a"
    }
    private_b = {
      cidr_block        = "10.1.12.0/24"
      availability_zone = "ap-south-1b"
    }
  }

  validation {
    condition     = length(var.private_subnets) >= 2
    error_message = "Configure at least two private subnets."
  }
  validation {
    condition = alltrue([
      for subnet in values(var.private_subnets) :
      can(cidrhost(subnet.cidr_block, 0))
    ])
    error_message = "Every private subnet must have a valid IPv4 CIDR block."
  }
}
