
output "bucket_name" {
  description = "Name of the RepTrack S3 bucket"
  value       = aws_s3_bucket.reptrack.id
}

output "website_endpoint" {
  description = "S3 static website endpoint"
  value       = aws_s3_bucket_website_configuration.reptrack.website_endpoint
}

output "aws_region" {
  description = "AWS region"
  value       = "us-east-1"
}
