variable "resource_group_name" {
  type        = string
  description = "The name of the resource group"
}

variable "location" {
  type        = string
  description = "The Azure region where resources will be created"
  default     = "canadacentral"
}

variable "virtual_network_name" {
  type        = string
  description = "The name of the virtual network"
  default     = "n01760616-VNET"
}

variable "subnet_name" {
  type        = string
  description = "The name of the subnet"
  default     = "n01760616-SUBNET"
}

variable "network_security_group_name" {
  type        = string
  description = "The name of the network security group"
  default     = "n01760616-NSG"
}

variable "vnet_address_space" {
  type        = list(string)
  description = "The address space for the virtual network"
  default     = ["10.0.0.0/16"]
}

variable "subnet_address_prefix" {
  type        = list(string)
  description = "The address prefix for the subnet"
  default     = ["10.0.0.0/24"]
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to network resources"
  default     = {}
}
