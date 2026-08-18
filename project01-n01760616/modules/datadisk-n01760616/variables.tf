variable "resource_group_name" {
  type        = string
  description = "The name of the resource group"
}

variable "location" {
  type        = string
  description = "The Azure region where resources will be created"
  default     = "canadacentral"
}

variable "data_disks" {
  type        = map(string)
  description = "Map of managed disk names to target virtual machine IDs"
}

variable "disk_size_gb" {
  type        = number
  description = "The size of each data disk in GB"
  default     = 10
}

variable "storage_account_type" {
  type        = string
  description = "The storage account type for data disks"
  default     = "Premium_LRS"
}

variable "lun" {
  type        = number
  description = "The LUN index for data disk attachments"
  default     = 0
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to data disk resources"
  default     = {}
}
