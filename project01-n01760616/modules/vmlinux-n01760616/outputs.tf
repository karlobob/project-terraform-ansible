output "vm_hostnames" {
  value = [for k, vm in azurerm_linux_virtual_machine.linux_vm : vm.computer_name]
}

output "vm_domain_names" {
  value = [for k, pip in azurerm_public_ip.linux_pip : pip.fqdn]
}

output "vm_private_ip_addresses" {
  value = [for k, vm in azurerm_linux_virtual_machine.linux_vm : vm.private_ip_address]
}

output "vm_public_ip_addresses" {
  value = [for k, pip in azurerm_public_ip.linux_pip : pip.ip_address]
}

output "linux_vm_ids" {
  value = { for k, vm in azurerm_linux_virtual_machine.linux_vm : k => vm.id }
}

output "linux_nic_ids" {
  value = { for k, nic in azurerm_network_interface.linux_nic : k => nic.id }
}
