provider "aws" {
  region  = "us-east-1"
  profile = "mng-administrator-access"

  skip_credentials_validation = true
  skip_requesting_account_id  = true

  assume_role {
    role_arn = "arn:aws:iam::${var.account_id}:role/terraform-execution-full-access"
  }
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.78.0"
    }

    local = {
      source  = "hashicorp/local"
      version = "2.5.2"
    }

    tls = {
      source  = "hashicorp/tls"
      version = "4.1.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "3.9.1"
    }

    http = {
      source  = "hashicorp/http"
      version = "3.5.0"
    }
  }
}
