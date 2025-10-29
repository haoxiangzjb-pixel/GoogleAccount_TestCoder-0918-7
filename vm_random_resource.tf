# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example using AWS provider - you can change this as needed
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Define the virtual machine resource
resource "aws_instance" "vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"                # Free tier eligible instance type
  
  # Optional: Add a name tag
  tags = {
    Name = "terraform-vm"
  }
  
  # Optional: Configure key pair for SSH access
  # key_name = "your-key-pair"
  
  # Optional: Configure security groups
  # vpc_security_group_ids = ["sg-12345678"]
}

# Output the instance ID
output "instance_id" {
  description = "ID of the created instance"
  value       = aws_instance.vm.id
}

# Output the public IP
output "public_ip" {
  description = "Public IP of the instance"
  value       = aws_instance.vm.public_ip
}