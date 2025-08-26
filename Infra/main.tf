provider "aws" {
  region = "us-east-1" # We can change the region as needed or we can parameterize it

}

# Bucket configuration
resource "aws_s3_bucket" "my_bucket" {
  bucket = "zohort-devops-koushik"

}

# Versioning configuration for the S3 bucket
resource "aws_s3_bucket_versioning" "my_bucket_versioning" {
  bucket = aws_s3_bucket.my_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Block public access configuration for the S3 bucket
resource "aws_s3_bucket_public_access_block" "my_bucket_block" {
  bucket = aws_s3_bucket.my_bucket.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

output "bucket_name" {
  value       = aws_s3_bucket.my_bucket.bucket
  description = "The name of the S3 bucket"
}
