# Arquivo de variáveis do Terraform para entrada de usuário

variable "region" {
  description = "Região da nuvem para implantação"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "Tipo de instância para os servidores"
  type        = string
  default     = "t2.micro"
}

variable "project_name" {
  description = "Nome do projeto"
  type        = string
  default     = "meu-projeto"
}

variable "environment" {
  description = "Ambiente de implantação (dev, staging, prod)"
  type        = string
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "O ambiente deve ser 'dev', 'staging' ou 'prod'."
  }
}

variable "key_name" {
  description = "Nome da chave SSH para acesso às instâncias"
  type        = string
}

variable "vpc_cidr" {
  description = "Bloco CIDR para a VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "enable_backup" {
  description = "Indica se backups devem ser habilitados"
  type        = bool
  default     = true
}

variable "instance_count" {
  description = "Número de instâncias a serem criadas"
  type        = number
  default     = 1
}