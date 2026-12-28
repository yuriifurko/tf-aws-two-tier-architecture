variable "account_id" {
  type        = string
  description = "ID of the AWS account to deploy to (dev), used in the provider role; value in terraform.tfvars (git-ignored)."

  validation {
    condition     = can(regex("^[0-9]{12}$", var.account_id))
    error_message = "The account ID must have exactly 12 digits."
  }
}

variable "instance_type" {
  type        = string
  default     = "t3a.micro"
  description = "EC2 instance type of the Auto Scaling group, used by module.ec2."
}
