variable "aws_region" {
  default = "eu-central-1"
}

variable "project_name" {
  default = "huss-project"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnets" {
  type = list(string)

  default = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]
}

variable "private_subnets" {
  type = list(string)

  default = [
    "10.0.11.0/24",
    "10.0.12.0/24"
  ]
}

variable "db_subnets" {
  type = list(string)

  default = [
    "10.0.21.0/24",
    "10.0.22.0/24"
  ]
}

variable "instance_type" {
  default = "t3.micro"
}

variable "key_name" {
  description = "AWS SSH key pair"
}

variable "ami_id" {
  description = "Amazon Linux 2 AMI"
}
