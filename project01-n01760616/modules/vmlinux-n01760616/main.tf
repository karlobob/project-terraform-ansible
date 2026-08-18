resource "azurerm_availability_set" "n01760616_avs" {
  name                         = var.linux_avs_name
  location                     = var.location
  resource_group_name          = var.resource_group_name
  platform_update_domain_count = 5
  platform_fault_domain_count  = 2
  tags                         = var.tags
}

resource "azurerm_public_ip" "linux_pip" {
  for_each            = var.linux_vms
  name                = "${each.key}-pip"
  resource_group_name = var.resource_group_name
  location            = var.location
  allocation_method   = "Static"
  domain_name_label   = each.key
  tags                = var.tags
}

resource "azurerm_network_interface" "linux_nic" {
  for_each            = var.linux_vms
  name                = "${each.key}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags

  ip_configuration {
    name                          = "${each.key}-ipconfig"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.linux_pip[each.key].id
  }
}

resource "azurerm_linux_virtual_machine" "linux_vm" {
  for_each            = var.linux_vms
  name                = each.key
  computer_name       = each.key
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = each.value
  admin_username      = var.admin_username
  availability_set_id = azurerm_availability_set.n01760616_avs.id
  tags                = var.tags

  network_interface_ids = [
    azurerm_network_interface.linux_nic[each.key].id
  ]

  admin_ssh_key {
    username   = var.admin_username
    public_key = file(var.public_key_path)
  }

  os_disk {
    name                 = "${each.key}-os-disk"
    caching              = var.os_disk_caching
    storage_account_type = var.os_disk_storage_account_type
    disk_size_gb         = var.os_disk_size
  }

  source_image_reference {
    publisher = var.linux_os_publisher
    offer     = var.linux_os_offer
    sku       = var.linux_os_sku
    version   = var.linux_os_version
  }

  boot_diagnostics {
    storage_account_uri = var.storage_account_primary_blob_endpoint
  }
}
