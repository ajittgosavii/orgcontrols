variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version"
  type        = string
  default     = "1.29"
}

variable "node_instance_type" {
  description = "EC2 instance type for worker nodes (must be from approved list)"
  type        = string
  default     = "t3.medium"
  validation {
    condition     = contains(["t3.small", "t3.medium", "t3.large", "t3.xlarge", "m5.large", "m5.xlarge", "m5.2xlarge", "r5.large", "r5.xlarge"], var.node_instance_type)
    error_message = "Instance type must be from the approved list."
  }
}

variable "node_count" {
  description = "Desired number of worker nodes"
  type        = number
  default     = 2
}

variable "node_max_count" {
  description = "Maximum number of worker nodes for auto-scaling"
  type        = number
  default     = 4
}

variable "vpc_id" {
  description = "VPC ID for the EKS cluster"
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs for the EKS cluster (minimum 2, across AZs)"
  type        = list(string)
}

variable "enable_cluster_logging" {
  description = "Enable CloudWatch logging for EKS"
  type        = bool
  default     = true
}

variable "enable_secrets_encryption" {
  description = "Enable envelope encryption for Kubernetes secrets"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Resource tags (must include Environment, Owner, CostCenter)"
  type        = map(string)
  default     = {}
}
