variable "create_zone" {
  description = "Whether to create a new Route53 zone."
  type        = bool
  default     = false
}
variable "zone_name" {
  description = "Name of the DNS zone."
  type        = string
}
variable "records" {
  description = "Map of DNS records to create."
  type = map(object({
    name    = string
    type    = string
    ttl     = number
    records = list(string)
  }))
  default = {}
}
variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {}
}
