variable "aws_region" {
  description = "AWS region where the bootstrap resources will be created."
  type        = string
  default     = "us-east-1"
}

variable "state_bucket_name" {
  description = "Name of the S3 bucket used for remote state storage. Must be globally unique."
  type        = string
}

variable "dynamodb_table_name" {
  description = "Name of the DynamoDB table used for state locking."
  type        = string
  default     = "terraform-locks"
}

variable "tags" {
  description = "A map of tags to apply to all resources."
  type        = map(string)
  default = {
    Project     = "enterprise-terraform-platform"
    ManagedBy   = "Terraform"
    Environment = "bootstrap"
  }
}

variable "github_org" {
  description = "GitHub organisation or username owning the repository."
  type        = string
  default     = "rsync-cloud"
}

variable "github_repo" {
  description = "GitHub repository name for OIDC trust."
  type        = string
  default     = "enterprise-terraform-platform"
}

# Optional – if you want to create an OIDC IAM role for GitHub Actions
variable "create_github_oidc_role" {
  description = "Whether to create an IAM role for GitHub Actions OIDC."
  type        = bool
  default     = true
}
