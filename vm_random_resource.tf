# Terraform configuration for a virtual machine
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = var.aws_region
}

# Variable definitions
variable "aws_region" {
  description = "AWS region for the resources"
  type        = string
  default     = "us-west-2"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

# Virtual Machine Resource (AWS EC2 Instance)
resource "random_id" "vm_id" {
  count       = 1
  byte_length = 8
}

resource "aws_instance" "vm_instance" {
  ami           = "ami-0c02fb55956c7d316" # Amazon Linux 2 AMI
  instance_type = var.instance_type
  key_name      = var.key_name

  tags = {
    Name = "vm-${random_id.vm_id.hex}"
  }
}

variable "key_name" {
  description = "Name of the AWS key pair"
  type        = string
}