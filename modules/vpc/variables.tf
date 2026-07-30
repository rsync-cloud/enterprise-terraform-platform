variable "name" {
  description = "Name of the VPC."
  type        = string
}
variable "cidr" {
  description = "CIDR block for the VPC."
  type        = string
}
variable "azs" {
  description = "List of availability zones."
  type        = list(string)
}
variable "public_subnets" {
  description = "CIDR blocks for public subnets (one per AZ)."
  type        = list(string)
}
variable "private_subnets" {
  description = "CIDR blocks for private subnets (one per AZ)."
  type        = list(string)
}
variable "enable_dns_hostnames" {
  description = "Enable DNS hostnames in the VPC."
  type        = bool
  default     = true
}
variable "enable_dns_support" {
  description = "Enable DNS support in the VPC."
  type        = bool
  default     = true
}
variable "create_igw" {
  description = "Create an Internet Gateway."
  type        = bool
  default     = true
}
variable "enable_nat_gateway" {
  description = "Create NAT Gateways (one per AZ)."
  type        = bool
  default     = false
}
variable "enable_flow_logs" {
  description = "Enable VPC Flow Logs to CloudWatch."
  type        = bool
  default     = false
}
variable "tags" {
  description = "Common tags to apply to all resources."
  type        = map(string)
  default     = {}
}
