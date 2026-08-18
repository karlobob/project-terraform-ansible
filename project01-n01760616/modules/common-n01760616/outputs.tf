output "log_analytics_workspace_name" {
  value = azurerm_log_analytics_workspace.n01760616_law.name
}

output "recovery_services_vault_name" {
  value = azurerm_recovery_services_vault.n01760616_rsv.name
}

output "storage_account_name" {
  value = azurerm_storage_account.n01760616_sa.name
}

output "storage_account_primary_blob_endpoint" {
  value = azurerm_storage_account.n01760616_sa.primary_blob_endpoint
}

output "log_analytics_workspace_id" {
  value = azurerm_log_analytics_workspace.n01760616_law.workspace_id
}
