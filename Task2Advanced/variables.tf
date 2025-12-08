variable "vpc_cidr" {
  description = "CIDR блок для VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  description = "CIDR блок для подсети"
  type        = string
  default     = "10.0.1.0/24"
}

variable "environment" {
  description = "Окружение развёртывания"
  type        = string
  default     = "production"
}

variable "region" {
  description = "AWS регион"
  type        = string
  default     = "us-east-1"
}