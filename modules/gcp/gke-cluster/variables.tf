variable "cluster_name" { type = string }
variable "project_id" { type = string }
variable "zone" { type = string; default = "us-central1-a" }
variable "node_count" { type = number; default = 2 }
variable "machine_type" { type = string; default = "e2-medium" }
