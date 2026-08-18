variable "project_name" {
  description = "Project prefix for EKS resources."
  type        = string
}

variable "environment" {
  description = "Environment name used in naming and tags."
  type        = string
}

variable "cluster_name" {
  description = "Optional override for EKS cluster name."
  type        = string
  default     = null
}

variable "vpc_id" {
  description = "Existing VPC ID where EKS is deployed."
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for EKS control plane and node groups."
  type        = list(string)
}

variable "public_subnet_ids" {
  description = "Public subnet IDs used by internet-facing Kubernetes load balancers."
  type        = list(string)
}

variable "kubernetes_version" {
  description = "Kubernetes version for the EKS control plane."
  type        = string
  default     = "1.30"
}

variable "cluster_endpoint_public_access" {
  description = "Whether the EKS API endpoint is accessible publicly."
  type        = bool
  default     = true
}

variable "cluster_endpoint_public_access_cidrs" {
  description = "CIDR blocks allowed to access the public EKS API endpoint."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "cluster_api_allowed_security_group_ids" {
  description = "Additional security groups allowed to access the EKS control plane endpoint on 443."
  type        = list(string)
  default     = []
}

variable "node_instance_types" {
  description = "EC2 instance types for managed node groups."
  type        = list(string)
  default     = ["t3.large"]
}

variable "node_capacity_type" {
  description = "Capacity type for node groups (ON_DEMAND or SPOT)."
  type        = string
  default     = "ON_DEMAND"
}

variable "node_desired_size" {
  description = "Desired number of worker nodes."
  type        = number
  default     = 2
}

variable "node_min_size" {
  description = "Minimum number of worker nodes."
  type        = number
  default     = 1
}

variable "node_max_size" {
  description = "Maximum number of worker nodes."
  type        = number
  default     = 4
}

variable "tags" {
  description = "Additional tags to apply to resources."
  type        = map(string)
  default     = {}
}

