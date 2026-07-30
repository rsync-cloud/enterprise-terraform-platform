variable "name" {
  type = string
}
variable "assume_role_principals" {
  type    = list(string)
  default = ["ec2.amazonaws.com"]
}
variable "policy_arns" {
  type    = list(string)
  default = []
}
variable "tags" {
  type    = map(string)
  default = {}
}
variable "create_instance_profile" {
  type    = bool
  default = false
}
