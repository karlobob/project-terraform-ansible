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
  description = "The ID of the subnet for Linux NICs"
}

variable "storage_account_primary_blob_endpoint" {
  type        = string
  description = "The primary blob endpoint of the storage account for boot diagnostics"
}

variable "linux_vms" {
  type        = map(string)
  description = "Map of Linux VM names to VM sizes"
  default = {
    "n01760616-u-vm1" = "Standard_D2as_v4"
    "n01760616-u-vm2" = "Standard_D2as_v4"
    "n01760616-u-vm3" = "Standard_D2as_v4"
  }
}

variable "linux_avs_name" {
  type        = string
  description = "The name of the Linux availability set"
  default     = "n01760616-u-avs"
}

variable "admin_username" {
  type        = string
  description = "The admin username for Linux VMs"
  default     = "n01760616"
}

variable "public_key_path" {
  type        = string
  description = "Path to the SSH public key"
  default     = "~/.ssh/id_rsa.pub"
}

variable "private_key_path" {
  type        = string
  description = "Path to the SSH private key used by provisioners"
  default     = "~/.ssh/id_rsa"
}

variable "linux_os_publisher" {
  type        = string
  description = "Publisher for the Linux OS image"
  default     = "OpenLogic"
}

variable "linux_os_offer" {
  type        = string
  description = "Offer for the Linux OS image"
  default     = "CentOS"
}

variable "linux_os_sku" {
  type        = string
  description = "SKU for the Linux OS image"
  default     = "8_5-gen2"
}

variable "linux_os_version" {
  type        = string
  description = "Version for the Linux OS image"
  default     = "latest"
}

variable "os_disk_storage_account_type" {
  type        = string
  description = "The storage account type for OS disks"
  default     = "Premium_LRS"
}

variable "os_disk_size" {
  type        = number
  description = "The size of the OS disk in GB"
  default     = 32
}

variable "os_disk_caching" {
  type        = string
  description = "The caching mode for OS disks"
  default     = "ReadWrite"
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to Linux VM resources"
  default     = {}
}
