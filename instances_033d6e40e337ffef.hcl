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
    instance_type = "t3.small"
    region      = "us-east-1"
    ami_id      = "ami-0c55b159cbfafe1f0"
    tags = {
      Environment = "production"
      Project     = "web-app"
    }
  },
  {
    name        = "db-server-1"
    instance_type = "t3.medium"
    region      = "us-west-2"
    ami_id      = "ami-0a602d8384277fdd5"
    tags = {
      Environment = "production"
      Project     = "database"
    }
  },
  {
    name        = "cache-server-1"
    instance_type = "t3.nano"
    region      = "eu-west-1"
    ami_id      = "ami-0ed927ee7c57405c3"
    tags = {
      Environment = "staging"
      Project     = "cache"
    }
  }
]
