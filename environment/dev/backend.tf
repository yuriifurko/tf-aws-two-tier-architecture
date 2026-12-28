terraform {
  required_version = ">= 1.12.0"

  # bucket and assume_role hold the account ID: they come from backend.hcl (git-ignored),
  # terraform init -backend-config=backend.hcl, template: backend.hcl.example
  backend "s3" {
    encrypt = true
    key     = "two-tier-architecture/terraform.tfstate"
    region  = "us-east-1"
    profile = "mng-administrator-access"
  }
}
