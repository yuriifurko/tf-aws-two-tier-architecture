terraform {
  required_version = ">= 1.12.0"

  backend "s3" {
    encrypt = true
    bucket  = "935454902317-terraform-dev"
    key     = "two-tier-architecture/terraform.tfstate"
    region  = "us-east-1"
    profile = "mng-administrator-access"

    assume_role = {
      role_arn = "arn:aws:iam::935454902317:role/terraform-execution-full-access"
    }
  }
}