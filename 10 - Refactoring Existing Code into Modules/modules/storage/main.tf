#################################
# Random S3 Bucket Name
#################################

resource "random_string" "bucket_name" {
  length  = 8
  special = false
}

resource "aws_s3_bucket" "bucket" {
  bucket        = "my-bucket-${lower(random_string.bucket_name.result)}"
  force_destroy = true
}