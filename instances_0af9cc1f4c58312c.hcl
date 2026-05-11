# Lista de instancias en HCL

instances = [
  {
    name        = "web-server-1"
    instance_type = "t3.micro"
    region      = "us-east-1"
    ami_id      = "ami-0c55b159cbfafe1f0"
    tags = {
      Environment = "production"
      Project     = "web-app"
    }
  },
  {
    name        = "web-server-2"
    instance_type = "t3.micro"
    region      = "us-east-1"
    ami_id      = "ami-0c55b159cbfafe1f0"
    tags = {
      Environment = "production"
      Project     = "web-app"
    }
  },
  {
    name        = "db-server-1"
    instance_type = "t3.small"
    region      = "us-west-2"
    ami_id      = "ami-0abcdef1234567890"
    tags = {
      Environment = "production"
      Project     = "database"
    }
  },
  {
    name        = "app-server-1"
    instance_type = "t3.medium"
    region      = "eu-west-1"
    ami_id      = "ami-0123456789abcdef0"
    tags = {
      Environment = "staging"
      Project     = "api-service"
    }
  }
]
