# Variables for the S3 module

variable "s3_bucket_name" {
  description = "The name of the S3 bucket to be created"
  type        = string
  default     = "sjb-bucket"
}