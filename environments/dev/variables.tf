variable "aws_region" {
  description = "AWS region for infrastructure"
  type        = string
  default     = "ap-south-1"
}

variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, staging or prod."
  }
}
variable "vpc_cidr" {
  description = "CIDR block for development VPC"
  type        = string
}

variable "vpc_name" {
  description = "Name of development VPC"
  type        = string
}
variable "allowed_ssh_cidr" {
  description = "IP address range allowed to connect through SSH"
  type        = string
}
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "instance_name" {
  description = "EC2 instance name"
  type        = string
  default     = "terraform-dev-web-server"
}
variable "s3_bucket_name" {
  description = "Unique bucket name for IAM practice"
  type        = string
}
