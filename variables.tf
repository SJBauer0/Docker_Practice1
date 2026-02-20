variable "ec2_instance_type" {
  default     = "t3.micro"
  description = "EC2 instance type for deploying resources"
}

variable "ec2_name_1" {
  default     = "ec2-instance-1"
  description = "Name of the first EC2 instance"
}

variable "ec2_name_2" {
  default     = "ec2-instance-2"
  description = "Name of the second EC2 instance"
}

variable "s3_bucket_name" {
  default     = "my-terraform-s3-bucket-sjb-2026"
  // Note: If this name is changed, update the bucket name in the docker_pull_image.sh 
  description = "Name of the S3 bucket"
}

variable "LaptopIPv4Address" {
  type        = string
  description = "Current IP of the Local Laptop"
}