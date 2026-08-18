variable "aws_region" {
  description = "AWS region for S3 and supporting resources."
  type        = string
}

variable "project_name" {
  description = "Project name used in resource names and tags."
  type        = string
}

variable "environment" {
  description = "Environment name for tagging (e.g. non-prod, prod)."
  type        = string
}

variable "bucket_name" {
  description = "Optional explicit S3 bucket name. Leave null to auto-generate one."
  type        = string
  default     = null
}

variable "price_class" {
  description = "CloudFront price class."
  type        = string
  default     = "PriceClass_100"
}

variable "cloudfront_certificate_arn" {
  description = "ACM certificate ARN for CloudFront distribution. If provided, enables HTTPS with custom domain."
  type        = string
  default     = null
}

variable "custom_domain_names" {
  description = "Optional custom DNS names (CNAMEs) for the CloudFront distribution."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Additional tags to apply to resources."
  type        = map(string)
  default     = {}
}
