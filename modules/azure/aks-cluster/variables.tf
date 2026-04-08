variable "cluster_name" { type = string }
variable "location" { type = string; default = "eastus" }
variable "resource_group_name" { type = string }
variable "kubernetes_version" { type = string; default = "1.29" }
variable "node_count" { type = number; default = 2 }
variable "node_vm_size" { type = string; default = "Standard_DS2_v2" }
variable "tags" { type = map(string); default = {} }
