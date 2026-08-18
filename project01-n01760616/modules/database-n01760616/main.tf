resource "azurerm_postgresql_flexible_server" "n01760616_postgresql" {
  name                   = var.postgresql_server_name
  resource_group_name    = var.resource_group_name
  location               = var.location
  version                = var.postgresql_version
  administrator_login    = var.postgresql_admin_username
  administrator_password = var.postgresql_admin_password
  zone                   = var.zone
  storage_mb             = var.storage_mb
  sku_name               = var.sku_name
  backup_retention_days  = 7
  tags                   = var.tags
}

resource "azurerm_postgresql_flexible_server_database" "n01760616_database" {
  name      = var.postgresql_database_name
  server_id = azurerm_postgresql_flexible_server.n01760616_postgresql.id
  charset   = "UTF8"
  collation = "en_US.utf8"
}
