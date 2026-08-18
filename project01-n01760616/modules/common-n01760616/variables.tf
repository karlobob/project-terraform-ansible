# look up variables in the root module
# Modify the variables
variable "resource_group_name" {
  type        = string
  description = "The name of the resource group"
}

variable "location" {
  type        = string
  description = "The Azure region where resources will be created"
  default     = "canadacentral"
}

variable "log_analytics_workspace_name" {
  type        = string
  description = "The name of the Log Analytics workspace"
  default     = "n01760616-LAW"
}

variable "recovery_services_vault_name" {
  type        = string
  description = "The name of the Recovery Services vault"
  default     = "n01760616-RSV"
}

variable "storage_account_name" {
  type        = string
  description = "The name of the storage account (must differ from Terraform backend storage)"
  default     = "n01760616sa"
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to common service resources"
  default     = {}
}
