locals {
  vpc_cidr = "10.0.0.0/16"
  azs      = slice(data.aws_availability_zones.available.names, 0, 3)

  project_name = "two-tier-arch"
  environment  = "dev"

  domain_name = "dev.awsworkshop.org"
  site_name   = "two-tier"
  site_domain = "${local.site_name}.${local.domain_name}"

  tags = {
    Name        = local.project_name
    Environment = local.environment
    OwnerName   = "Yurii Furko"
    OwnerEmail  = "yurii.furko@gmail.com"
    ManagedBy   = "Terraform"
    Department  = "DevOps"
  }
}
