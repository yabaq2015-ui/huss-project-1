variable "project_name" {}

variable "name" {}

variable "ami_id" {}

variable "instance_type" {}

# Changed from subnet_id -> subnet_ids
variable "subnet_ids" {
  type = list(string)
}

# Keep SGs as list
variable "security_group_ids" {
  type = list(string)
}

variable "key_name" {}

variable "user_data" {}
