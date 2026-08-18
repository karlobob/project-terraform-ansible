output "windows_hostname" {
  value = azurerm_windows_virtual_machine.windows_vm[*].computer_name
}

output "windows_domain_name" {
  value = azurerm_public_ip.windows_pip[*].fqdn
}

output "windows_private_ip_address" {
  value = azurerm_windows_virtual_machine.windows_vm[*].private_ip_address
}

output "windows_public_ip_address" {
  value = azurerm_public_ip.windows_pip[*].ip_address
}

output "windows_vm_ids" {
  value = {
    for i, vm in azurerm_windows_virtual_machine.windows_vm :
    "${var.windows_name_prefix}${i + 1}" => vm.id
  }
}
