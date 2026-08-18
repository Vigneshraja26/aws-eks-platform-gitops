variable "project_name" {
  description = "Project prefix for ECR resources."
  type        = string
}

variable "environment" {
  description = "Environment name used in naming and tags."
  type        = string
}

variable "repository_name" {
  description = "Optional override for ECR repository name."
  type        = string
  default     = null
}

variable "image_tag_mutability" {
  description = "Whether image tags are mutable (MUTABLE or IMMUTABLE)."
  type        = string
  default     = "MUTABLE"
}

variable "scan_on_push" {
  description = "Enable image scanning when images are pushed."
  type        = bool
  default     = true
}

variable "max_image_count" {
  description = "Number of recent images to keep before lifecycle cleanup."
  type        = number
  default     = 50
}

variable "tags" {
  description = "Additional tags to apply to resources."
  type        = map(string)
  default     = {}
}
