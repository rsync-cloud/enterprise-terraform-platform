variable "cluster_name" {
  description = "Name of the EKS cluster."
  type        = string
}
variable "cluster_version" {
  description = "Kubernetes version for the cluster."
  type        = string
  default     = "1.30"
}
variable "cluster_role_arn" {
  description = "ARN of the IAM role for the cluster."
  type        = string
}
variable "node_role_arn" {
  description = "ARN of the IAM role for worker nodes."
  type        = string
}
variable "subnet_ids" {
  description = "List of subnet IDs for the cluster."
  type        = list(string)
}
variable "endpoint_private_access" {
  description = "Enable private API server endpoint."
  type        = bool
  default     = true
}
variable "endpoint_public_access" {
  description = "Enable public API server endpoint."
  type        = bool
  default     = false
}
variable "node_groups" {
  description = "Configuration for managed node groups."
  type = map(object({
    instance_types = list(string)
    capacity_type  = string
    desired_size   = number
    max_size       = number
    min_size       = number
    subnet_ids     = list(string)
  }))
  default = {}
}
variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {}
}
