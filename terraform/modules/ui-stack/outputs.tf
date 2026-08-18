output "s3_bucket_name" {
  description = "S3 bucket containing the UI build artifact"
  value       = aws_s3_bucket.ui.bucket
}

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID"
  value       = aws_cloudfront_distribution.ui.id
}

output "cloudfront_domain_name" {
  description = "CloudFront domain name for the deployed UI"
  value       = aws_cloudfront_distribution.ui.domain_name
}
