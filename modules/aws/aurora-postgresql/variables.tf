variable "cluster_identifier" {
  description = "Aurora cluster identifier"
  type        = string
}

variable "engine_version" {
  description = "Aurora PostgreSQL engine version"
  type        = string
  default     = "15.4"
}

variable "master_username" {
  description = "Master username"
  type        = string
  default     = "cobaltadmin"
}

variable "master_password" {
  description = "Master password"
  type        = string
  sensitive   = true
}

variable "instance_class" {
  description = "DB instance class (must be from approved list)"
  type        = string
  default     = "db.r6g.large"
  validation {
    condition     = contains(["db.r6g.large", "db.r6g.xlarge", "db.r6g.2xlarge", "db.r5.large", "db.r5.xlarge", "db.t3.medium"], var.instance_class)
    error_message = "Instance class must be from the approved list."
  }
}

variable "multi_az" {
  description = "Enable Multi-AZ (required for production)"
  type        = bool
  default     = true
}

variable "backup_retention_days" {
  description = "Backup retention period (minimum 7 days)"
  type        = number
  default     = 7
  validation {
    condition     = var.backup_retention_days >= 7
    error_message = "Backup retention must be at least 7 days."
  }
}

variable "deletion_protection" {
  description = "Enable deletion protection"
  type        = bool
  default     = true
}

variable "vpc_id" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "allowed_cidrs" {
  description = "CIDRs allowed to connect to Aurora"
  type        = list(string)
  default     = ["10.0.0.0/8"]
}

variable "tags" {
  type    = map(string)
  default = {}
}
