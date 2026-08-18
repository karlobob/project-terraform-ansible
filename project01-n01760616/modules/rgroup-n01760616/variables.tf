variable "resource_group_name" {
  type        = string
  description = "The name of the resource group"
  default     = "n01760616-RG"
}

variable "location" {
  type        = string
  description = "The Azure region where the resource group will be created"
  default     = "canadacentral"
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the resource group"
  default     = {}
}
