variable "aws_region" {
  description = "AWS region where resources will be created."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Short project name used in resource names and tags."
  type        = string
  default     = "devops-lab"

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.project_name))
    error_message = "project_name must contain only lowercase letters, numbers, and hyphens."
  }
}

variable "environment" {
  description = "Deployment environment name."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "test", "stage", "prod"], var.environment)
    error_message = "environment must be one of: dev, test, stage, prod."
  }
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.20.0.0/16"
}

variable "public_subnets" {
  description = "Map of public subnet definitions."
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))

  default = {
    public-a = {
      cidr_block        = "10.20.10.0/24"
      availability_zone = "us-east-1a"
    }
    public-b = {
      cidr_block        = "10.20.20.0/24"
      availability_zone = "us-east-1b"
    }
  }
}

variable "private_subnets" {
  description = "Map of private subnet definitions. No NAT Gateway is created by default."
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))

  default = {
    private-a = {
      cidr_block        = "10.20.110.0/24"
      availability_zone = "us-east-1a"
    }
    private-b = {
      cidr_block        = "10.20.120.0/24"
      availability_zone = "us-east-1b"
    }
  }
}

variable "additional_tags" {
  description = "Additional tags applied to all supported resources."
  type        = map(string)
  default     = {}
}
