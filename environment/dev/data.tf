data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_route53_zone" "main" {
  name = local.domain_name
}

data "http" "myip" {
  url = "http://ipv4.icanhazip.com"

  request_headers = {
    Accept = "application/json"
  }
}
