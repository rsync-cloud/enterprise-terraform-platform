variable "name" {
  description = "Alias name for the KMS key."
  type        = string
}
variable "description" {
  description = "Description of the KMS key."
  type        = string
  default     = "KMS key"
}
variable "deletion_window" {
  description = "Key deletion window in days."
  type        = number
  default     = 30
}
variable "enable_key_rotation" {
  description = "Enable automatic key rotation."
  type        = bool
  default     = true
}
variable "policy" {
  description = "IAM policy for the key."
  type        = string
  default     = ""
}
variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {}
}
