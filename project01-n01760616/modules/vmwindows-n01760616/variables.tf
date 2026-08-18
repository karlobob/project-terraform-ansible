variable "resource_group_name" {
  type        = string
  description = "The name of the resource group"
}

variable "location" {
  type        = string
  description = "The Azure region where resources will be created"
  default     = "canadacentral"
}

variable "subnet_id" {
  type        = string
  description = "The ID of the subnet for Windows NICs"
}

variable "storage_account_primary_blob_endpoint" {
  type        = string
  description = "The primary blob endpoint of the storage account for boot diagnostics"
}

variable "windows_vm_count" {
  type        = number
  description = "The number of Windows VMs to create"
  default     = 1
}

variable "windows_name_prefix" {
  type        = string
  description = "Prefix for Windows VM names"
  default     = "n01760616-w-vm"
}

variable "windows_vm_size" {
  type        = string
  description = "The size of the Windows VMs"
  default     = "Standard_D2as_v4"
}

variable "windows_avs_name" {
  type        = string
  description = "The name of the Windows availability set"
  default     = "n01760616-w-avs"
}

variable "windows_admin_username" {
  type        = string
  description = "The admin username for Windows VMs"
  default     = "n01760616"
}

variable "windows_admin_password" {
  type        = string
  description = "The admin password for Windows VMs"
  default     = "Password123!"
  sensitive   = true
}

variable "windows_dns_label_prefix" {
  type        = string
  description = "Prefix for unique DNS labels on public IPs"
  default     = "n01760616-w-vm"
}

variable "windows_os_publisher" {
  type        = string
  description = "Publisher for the Windows OS image"
  default     = "MicrosoftWindowsServer"
}

variable "windows_os_offer" {
  type        = string
  description = "Offer for the Windows OS image"
  default     = "WindowsServer"
}

variable "windows_os_sku" {
  type        = string
  description = "SKU for the Windows OS image"
  default     = "2016-Datacenter"
}

variable "windows_os_version" {
  type        = string
  description = "Version for the Windows OS image"
  default     = "latest"
}

variable "windows_os_disk_storage_account_type" {
  type        = string
  description = "The storage account type for OS disks"
  default     = "StandardSSD_LRS"
}

variable "windows_os_disk_size" {
  type        = number
  description = "The size of the OS disk in GB"
  default     = 128
}

variable "windows_os_disk_caching" {
  type        = string
  description = "The caching mode for OS disks"
  default     = "ReadWrite"
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to Windows VM resources"
  default     = {}
}
