variable "resource_group_name" {
  type        = string
  description = "The name of the resource group"
}

variable "location" {
  type        = string
  description = "The Azure region where resources will be created"
  default     = "canadacentral"
}

variable "linux_nic_ids" {
  type        = map(string)
  description = "Map of Linux VM names to network interface IDs"
}

variable "load_balancer_name" {
  type        = string
  description = "The name of the load balancer"
  default     = "n01760616-LB"
}

variable "public_ip_name" {
  type        = string
  description = "The name of the load balancer public IP"
  default     = "n01760616-LB-pip"
}

variable "frontend_port" {
  type        = number
  description = "The frontend port for the load balancing rule"
  default     = 80
}

variable "backend_port" {
  type        = number
  description = "The backend port for the load balancing rule"
  default     = 80
}

variable "probe_port" {
  type        = number
  description = "The port for the health probe"
  default     = 80
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to load balancer resources"
  default     = {}
}
