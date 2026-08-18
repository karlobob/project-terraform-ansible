output "data_disk_names" {
  value = [for k, disk in azurerm_managed_disk.data_disk : disk.name]
}

output "data_disk_ids" {
  value = { for k, disk in azurerm_managed_disk.data_disk : k => disk.id }
}
