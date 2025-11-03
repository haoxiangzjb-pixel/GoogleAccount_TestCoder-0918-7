# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example providers - adjust based on your cloud provider
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Define a virtual machine resource (example for AWS)
resource "aws_instance" "vm" {
  ami           = "ami-0c55b159cbfafe1d0" # Amazon Linux 2 AMI
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-vm"
  }
}