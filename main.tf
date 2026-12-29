terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    archive = {
      source  = "hashicorp/archive"
      version = "~> 2.0"
    }
  }
}

provider "aws" {
  region = "ap-northeast-3"
}

variable "app_name" {
  description = "Application name"
  type        = string
  default     = "go-lambda-example"
}

variable "domain_name" {
  description = "Custom domain name of the API"
  type        = string
  default     = "lambda.compile-error.net"
}

data "archive_file" "lambda_zip" {
  type             = "zip"
  source_file      = "build/bin/bootstrap"
  output_path      = "build/bin/app.zip"
  output_file_mode = "0755"
}

output "api_url" {
  value = aws_api_gateway_stage.prod.invoke_url
}

output "custom_domain_url" {
  value = "https://${aws_api_gateway_domain_name.domain.domain_name}/"
}
