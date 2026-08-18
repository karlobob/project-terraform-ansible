variable "location" {
  type        = string
  description = "Azure region for all project01 resources"
  default     = "canadacentral"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the project resource group"
  default     = "n01760616-RG"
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
