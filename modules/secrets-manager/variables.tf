variable "name" {
  description = "Name of the secret."
  type        = string
}
variable "secret_string" {
  description = "Secret value."
  type        = string
  sensitive   = true
}
variable "kms_key_id" {
  description = "KMS key ARN for encryption."
  type        = string
  default     = ""
}
variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {}
}
