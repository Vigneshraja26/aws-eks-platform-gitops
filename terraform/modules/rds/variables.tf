variable "project_name" {
  description = "Project prefix for RDS resources."
  type        = string
}

variable "environment" {
  description = "Environment name used in naming and tags."
  type        = string
}

variable "identifier" {
  description = "Optional override for DB instance identifier."
  type        = string
  default     = null
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for the DB subnet group."
  type        = list(string)
}

variable "vpc_id" {
  description = "Existing VPC ID where RDS is deployed."
  type        = string
}

variable "engine" {
  description = "Database engine name."
  type        = string
  default     = "postgres"
}

variable "engine_version" {
  description = "Database engine version."
  type        = string
  default     = "16.3"
}

variable "instance_class" {
  description = "RDS instance class."
  type        = string
  default     = "db.t4g.medium"
}

variable "allocated_storage" {
  description = "Initial allocated storage in GiB."
  type        = number
  default     = 20
}

variable "max_allocated_storage" {
  description = "Maximum autoscaled storage in GiB."
  type        = number
  default     = 100
}

variable "db_name" {
  description = "Optional initial database name."
  type        = string
  default     = null
}

variable "master_username" {
  description = "Master username for the database."
  type        = string
  default     = "appadmin"
}

variable "manage_master_user_password" {
  description = "Store and manage DB master password in AWS Secrets Manager."
  type        = bool
  default     = true
}

variable "master_password" {
  description = "Master password if manage_master_user_password is false."
  type        = string
  default     = null
  sensitive   = true
}

variable "db_secret_name" {
  description = "Name of the Secrets Manager secret that stores DB credentials."
  type        = string
  default     = "app-rds-master-secret"
}

variable "port" {
  description = "Database listener port."
  type        = number
  default     = 5432
}

variable "multi_az" {
  description = "Whether to enable Multi-AZ deployment."
  type        = bool
  default     = true
}

variable "backup_retention_period" {
  description = "Number of days to retain backups."
  type        = number
  default     = 7
}

variable "deletion_protection" {
  description = "Whether to enable deletion protection."
  type        = bool
  default     = true
}

variable "skip_final_snapshot" {
  description = "Skip final snapshot on destroy."
  type        = bool
  default     = false
}

variable "rds_allowed_security_group_ids" {
  description = "Security groups allowed ingress to the DB port."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Additional tags to apply to resources."
  type        = map(string)
  default     = {}
}
