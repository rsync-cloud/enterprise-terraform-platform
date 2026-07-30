output "state_bucket_name" {
  value       = aws_s3_bucket.state.id
  description = "Name of the S3 bucket used for remote state."
}

output "state_bucket_arn" {
  value       = aws_s3_bucket.state.arn
  description = "ARN of the state bucket."
}

output "dynamodb_table_name" {
  value       = aws_dynamodb_table.state_lock.id
  description = "Name of the DynamoDB lock table."
}

output "kms_key_arn" {
  value       = aws_kms_key.state.arn
  description = "ARN of the KMS key used for bucket encryption."
}

output "github_actions_role_arn" {
  description = "ARN of the IAM role for GitHub Actions (if created)."
  value       = var.create_github_oidc_role ? aws_iam_role.github_actions[0].arn : null
}
