variable "location" {
  type    = string
  default = "eastus"
}

variable "project_name" {
  type    = string
  default = "az-kv-rbac"
}

variable "vault_name" {
  description = "Key Vault name must be globally unique."
  type        = string
  default     = "amiel-kv-demo-12345"
}