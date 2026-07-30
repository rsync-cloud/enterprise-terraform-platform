variable "domain_name" {
  description = "Primary domain name."
  type        = string
}
variable "subject_alternative_names" {
  description = "Subject alternative names."
  type        = list(string)
  default     = []
}
variable "validation_method" {
  description = "Validation method (DNS or EMAIL)."
  type        = string
  default     = "DNS"
}
variable "hosted_zone_id" {
  description = "Route53 hosted zone ID for DNS validation."
  type        = string
  default     = ""
}
variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {}
}
