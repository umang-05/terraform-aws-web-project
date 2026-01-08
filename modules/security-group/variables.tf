variable "vpc_id" {
  description = "VPC ID where security group will be created"
  type        = string
}

variable "sg_name" {
  description = "Name of the security group"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed for SSH access"
  type        = string
}

variable "allowed_http_cidr" {
  description = "CIDR allowed for HTTP access"
  type        = string
}
