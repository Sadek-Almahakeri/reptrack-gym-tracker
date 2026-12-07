
resource "aws_s3_bucket" "reptrack" {
  bucket_prefix = "reptrack-gym-tracker-"

  tags = {
    Project     = "RepTrack"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}

resource "aws_s3_bucket_website_configuration" "reptrack" {
  bucket = aws_s3_bucket.reptrack.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "index.html"
  }
}

resource "aws_s3_bucket_versioning" "reptrack" {
  bucket = aws_s3_bucket.reptrack.id

  versioning_configuration {
    status = "Enabled"
  }
}
