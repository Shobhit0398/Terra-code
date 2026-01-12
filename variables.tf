variable "aws_region" {
  default = "us-east-1"
  type        = string
}

variable "env" {
  description = "Environment name"
  type        = string
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
  type        = string
}

variable "public_subnet_cidr" {
  default = "10.0.1.0/24"
  type        = string
}

variable "instance_type" {
  default = "t2.micro"
  type        = string
}

variable "key_name" {
  description = "EC2 key pair name"
  type        = string
}