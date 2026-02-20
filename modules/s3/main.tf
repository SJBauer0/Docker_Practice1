# S3 Instance module

# --------------
#  S3 Resource
# --------------

resource "aws_s3_bucket" "sjb-bucket" {
  bucket = var.s3_bucket_name

  tags = {
    Name = "sjb-bucket"
  }
}
