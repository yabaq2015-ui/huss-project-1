variable "project_name" {}
variable "name" {}
variable "ami_id" {}
variable "instance_type" {}
variable "subnet_ids" {
  type = list(string)
}
variable "security_group_ids" {
  type = list(string)
}
variable "key_name" {}
variable "user_data" {}
variable "associate_public_ip" {
  type = bool
}
