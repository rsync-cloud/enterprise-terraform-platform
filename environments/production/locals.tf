locals {
  common_tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
    Repository  = "enterprise-terraform-platform"
  }
}
