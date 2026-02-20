# Outputs for the S3 module

output "bucket_id" {
  value = aws_s3_bucket.sjb-bucket.id
  description = "S3 Id"
}

output "bucket_arn" {
  value = aws_s3_bucket.sjb-bucket.arn
}