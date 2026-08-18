resource "azurerm_resource_group" "n01760616_rg" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}
