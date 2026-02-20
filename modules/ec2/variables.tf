# Variables for EC2 module

variable "ec2_instance_type" {
  default     = "t3.micro"
  description = "EC2 instance type for deploying resources"
}

variable "aws_region" {
  default     = "us-east-1"
  description = "AWS region for deploying resources"
}

variable "iam_instance_profile" {
  type        = string
  description = "IAM instance profile for EC2 instances to access S3 bucket"
}

variable "Name" {
  type = string
  description = "name"
}

variable "user_data" {
  type = string
  description = "user data"
}

variable "subnet_id" {
  type = string
  description = "subnet id"
}

variable "security_group_ids" {
  type = list(string)
  description = "security group ids"
}
