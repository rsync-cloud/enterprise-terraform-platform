variable "name" {
  description = "Name of the CloudWatch log group."
  type        = string
}

variable "retention_in_days" {
  description = "Retention period in days."
  type        = number
  default     = 30
}

variable "kms_key_id" {
  description = "KMS key ARN for log group encryption."
  type        = string
  default     = ""
}

variable "alarms" {
  description = "Map of CloudWatch metric alarms."
  type = map(object({
    comparison_operator       = string
    evaluation_periods        = number
    metric_name               = string
    namespace                 = string
    period                    = number
    statistic                 = string
    threshold                 = number
    alarm_description         = string
    dimensions                = map(string)
    alarm_actions             = list(string)
    ok_actions                = list(string)
    insufficient_data_actions = list(string)
  }))
  default = {}
}

variable "tags" {
  description = "Tags to apply to resources."
  type        = map(string)
  default     = {}
}
