output "resource_group_name" {
  value = module.rgroup_n01760616.resource_group_name
}

output "virtual_network_name" {
  value = module.network_n01760616.virtual_network_name
}

output "subnet_name" {
  value = module.network_n01760616.subnet_name
}

output "log_analytics_workspace_name" {
  value = module.common_n01760616.log_analytics_workspace_name
}

output "recovery_services_vault_name" {
  value = module.common_n01760616.recovery_services_vault_name
}

output "storage_account_name" {
  value = module.common_n01760616.storage_account_name
}

output "vm_hostnames" {
  value = module.vmlinux_n01760616.vm_hostnames
}

output "vm_domain_names" {
  value = module.vmlinux_n01760616.vm_domain_names
}

output "vm_private_ip_addresses" {
  value = module.vmlinux_n01760616.vm_private_ip_addresses
}

output "vm_public_ip_addresses" {
  value = module.vmlinux_n01760616.vm_public_ip_addresses
}

output "windows_hostname" {
  value = module.vmwindows_n01760616.windows_hostname
}

output "windows_domain_name" {
  value = module.vmwindows_n01760616.windows_domain_name
}

output "windows_private_ip_address" {
  value = module.vmwindows_n01760616.windows_private_ip_address
}

output "windows_public_ip_address" {
  value = module.vmwindows_n01760616.windows_public_ip_address
}

output "load_balancer_name" {
  value = module.loadbalancer_n01760616.load_balancer_name
}

output "database_instance_name" {
  value = module.database_n01760616.database_instance_name
}

output "data_disk_names" {
  value = module.datadisk_n01760616.data_disk_names
}
