provider "aws" {
  region = "ap-south-1"
}

resource "aws_s3_bucket" "test-bucket" {
  bucket = "test-bucket"
  acl    = "private"

  tags = {
    Project     = "test-bucket"
    ManagedBy   = "terraform"
  }
}

output "s3_bucket_name" {
  value = aws_s3_bucket.test-bucket.id
}

output "s3_bucket_arn" {
  value = aws_s3_bucket.test-bucket.arn
}

output "s3_bucket_endpoint" {
  value = aws_s3_bucket.test-bucket.website_endpoint
}