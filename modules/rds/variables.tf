variable "db_name" {}
variable "username" {}
variable "password" {
  sensitive = true
}

variable "subnet_ids" {
  type = list(string)
}

variable "security_group_id" {
  type = string
}
