variable "identifier" {
  description = "RDS instance identifier."
  type        = string
}
variable "engine" {
  description = "Database engine."
  type        = string
  default     = "mysql"
}
variable "engine_version" {
  description = "Engine version."
  type        = string
  default     = "8.0"
}
variable "instance_class" {
  description = "Instance class."
  type        = string
  default     = "db.t3.micro"
}
variable "allocated_storage" {
  description = "Allocated storage in GB."
  type        = number
  default     = 20
}
variable "storage_encrypted" {
  description = "Enable storage encryption."
  type        = bool
  default     = true
}
variable "kms_key_arn" {
  description = "KMS key ARN for encryption."
  type        = string
  default     = ""
}
variable "db_name" {
  description = "Name of the database."
  type        = string
}
variable "username" {
  description = "Master username."
  type        = string
}
variable "password" {
  description = "Master password."
  type        = string
  sensitive   = true
}
variable "subnet_ids" {
  description = "Subnet IDs for DB subnet group."
  type        = list(string)
}
variable "vpc_security_group_ids" {
  description = "Security group IDs for the instance."
  type        = list(string)
}
variable "skip_final_snapshot" {
  description = "Skip final snapshot on destroy."
  type        = bool
  default     = false
}
variable "backup_retention_period" {
  description = "Backup retention period in days."
  type        = number
  default     = 7
}
variable "multi_az" {
  description = "Enable Multi-AZ deployment."
  type        = bool
  default     = false
}
variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {}
}
