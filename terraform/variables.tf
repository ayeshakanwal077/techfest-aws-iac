variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "server_count" {
  type    = number
  default = 2
  validation {
    condition     = var.server_count >= 2
    error_message = "At least 2 servers are required."
  }
}

variable "my_ip_cidr" {
  type = string
}

variable "key_name" {
  type = string
}

variable "ami_id" {
  type = string
}
