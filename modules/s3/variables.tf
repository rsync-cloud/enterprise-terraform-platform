variable "bucket_name" {
  description = "Name of the S3 bucket."
  type        = string
}
variable "force_destroy" {
  description = "Allow bucket to be destroyed even if it contains objects."
  type        = bool
  default     = false
}
variable "versioning" {
  description = "Enable versioning on the bucket."
  type        = bool
  default     = true
}
variable "sse_algorithm" {
  description = "Server-side encryption algorithm."
  type        = string
  default     = "AES256"
}
variable "policy" {
  description = "IAM policy document for the bucket."
  type        = string
  default     = ""
}
variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {}
}
