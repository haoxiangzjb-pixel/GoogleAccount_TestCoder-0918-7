resource "server_instance" "example" {
  name        = "web-server-01"
  image       = "ubuntu-20.04"
  size        = "medium"
  region      = "us-east-1"
  
  network_interface {
    subnet_id = "subnet-12345"
    public_ip = true
  }
  
  security_groups = [
    "sg-12345",
    "sg-54321"
  ]
  
  tags = {
    Environment = "production"
    Owner       = "team-xyz"
    Name        = "web-server"
  }
}
