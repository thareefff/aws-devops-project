output "s3_bucket_name" {
  description = "Created S3 bucket name"
  value       = aws_s3_bucket.devops_bucket.id
}

output "aws_region" {
  description = "AWS deployment region"
  value       = "ap-southeast-1"
}
