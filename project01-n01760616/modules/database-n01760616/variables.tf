variable "resource_group_name" {
  type        = string
  description = "The name of the resource group"
}

variable "location" {
  type        = string
  description = "The Azure region where resources will be created"
  default     = "canadacentral"
}

variable "postgresql_server_name" {
  type        = string
  description = "The name of the PostgreSQL flexible server"
  default     = "n01760616-pg-flex"
}

variable "postgresql_database_name" {
  type        = string
  description = "The name of the PostgreSQL database"
  default     = "n01760616db"
}

variable "postgresql_version" {
  type        = string
  description = "The PostgreSQL version"
  default     = "16"
}

variable "postgresql_admin_username" {
  type        = string
  description = "The administrator username for PostgreSQL"
  default     = "pgadminn01760616"
}

variable "postgresql_admin_password" {
  type        = string
  description = "The administrator password for PostgreSQL"
  default     = "Password123!"
  sensitive   = true
}

variable "sku_name" {
  type        = string
  description = "The SKU for the PostgreSQL flexible server"
  default     = "B_Standard_B1ms"
}

variable "storage_mb" {
  type        = number
  description = "The max storage in MB for PostgreSQL"
  default     = 32768
}

variable "zone" {
  type        = string
  description = "The availability zone for PostgreSQL"
  default     = "1"
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to PostgreSQL resources"
  default     = {}
}
