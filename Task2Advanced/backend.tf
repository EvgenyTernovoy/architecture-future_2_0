terraform {
  backend "s3" {
    endpoint   = "https://minio.example.com"  # URL MinIO сервера
    bucket     = "terraform-state"
    key        = "prod/terraform.tfstate"
    region     = "us-east-1"

    # Для MinIO
    skip_region_validation      = true
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    force_path_style            = true

    # Использование переменных окружения для чувствительных данных
    access_key = "${env.MINIO_ACCESS_KEY}"
    secret_key = "${env.MINIO_SECRET_KEY}"
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}