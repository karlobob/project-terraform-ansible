resource "azurerm_availability_set" "n01760616_w_avs" {
  name                         = var.windows_avs_name
  location                     = var.location
  resource_group_name          = var.resource_group_name
  platform_update_domain_count = 5
  platform_fault_domain_count  = 2
  managed                      = true
  tags                         = var.tags
}

resource "azurerm_public_ip" "windows_pip" {
  count               = var.windows_vm_count
  name                = "${var.windows_name_prefix}${count.index + 1}-pip"
  resource_group_name = var.resource_group_name
  location            = var.location
  allocation_method   = "Static"
  domain_name_label   = "${var.windows_dns_label_prefix}${count.index + 1}"
  tags                = var.tags
}

resource "azurerm_network_interface" "windows_nic" {
  count               = var.windows_vm_count
  name                = "${var.windows_name_prefix}${count.index + 1}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags

  ip_configuration {
    name                          = "${var.windows_name_prefix}${count.index + 1}-ipconfig"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.windows_pip[count.index].id
  }
}

resource "azurerm_windows_virtual_machine" "windows_vm" {
  count               = var.windows_vm_count
  name                = "${var.windows_name_prefix}${count.index + 1}"
  computer_name       = "${var.windows_name_prefix}${count.index + 1}"
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = var.windows_vm_size
  admin_username      = var.windows_admin_username
  admin_password      = var.windows_admin_password
  availability_set_id = azurerm_availability_set.n01760616_w_avs.id
  tags                = var.tags

  network_interface_ids = [
    azurerm_network_interface.windows_nic[count.index].id
  ]

  os_disk {
    name                 = "${var.windows_name_prefix}${count.index + 1}-os-disk"
    caching              = var.windows_os_disk_caching
    storage_account_type = var.windows_os_disk_storage_account_type
    disk_size_gb         = var.windows_os_disk_size
  }

  source_image_reference {
    publisher = var.windows_os_publisher
    offer     = var.windows_os_offer
    sku       = var.windows_os_sku
    version   = var.windows_os_version
  }

  boot_diagnostics {
    storage_account_uri = var.storage_account_primary_blob_endpoint
  }

  winrm_listener {
    protocol = "Http"
  }
}
