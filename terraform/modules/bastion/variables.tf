variable "project_name" {
  description = "Project prefix for bastion resources."
  type        = string
}

variable "environment" {
  description = "Environment name used in naming and tags."
  type        = string
}

variable "vpc_id" {
  description = "Existing VPC ID where the bastion is deployed."
  type        = string
}

variable "subnet_id" {
  description = "Private subnet ID where the bastion instance will be launched."
  type        = string
}

variable "ami_id" {
  description = "AMI ID for the bastion instance."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the bastion host."
  type        = string
  default     = "t3.micro"
}

variable "create_ssm_vpc_endpoints" {
  description = "Whether to create interface VPC endpoints for SSM access from private subnets."
  type        = bool
  default     = true
}

variable "private_subnet_ids" {
  description = "Private subnet IDs used for SSM interface VPC endpoints."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Additional tags to apply to resources."
  type        = map(string)
  default     = {}
}
