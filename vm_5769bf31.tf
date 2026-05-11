# Ресурс виртуальной машины AWS EC2

resource "aws_instance" "vm" {
  ami           = "ami-0c55b159cbfafe1f0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"

  tags = {
    Name        = "terraform-vm"
    Environment = "development"
  }
}
