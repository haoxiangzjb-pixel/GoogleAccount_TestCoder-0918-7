# Arquivo de variáveis do Terraform com nome aleatório

variable "database_username" {
  description = "Nome de usuário para o banco de dados"
  type        = string
}

variable "database_password" {
  description = "Senha para o banco de dados"
  type        = string
  sensitive   = true
}

variable "database_name" {
  description = "Nome do banco de dados"
  type        = string
  default     = "myapp_db"
}

variable "database_port" {
  description = "Porta do banco de dados"
  type        = number
  default     = 5432
}

variable "storage_size" {
  description = "Tamanho do armazenamento em GB"
  type        = number
  default     = 20
}

variable "tags" {
  description = "Tags para recursos na nuvem"
  type        = map(string)
  default = {
    Owner       = "team"
    Environment = "development"
    Project     = "terraform-demo"
  }
}