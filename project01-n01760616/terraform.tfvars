location            = "canadacentral"
resource_group_name = "n01760616-RG"

linux_vms = {
  "n01760616-u-vm1" = "Standard_D2as_v4"
  "n01760616-u-vm2" = "Standard_D2as_v4"
  "n01760616-u-vm3" = "Standard_D2as_v4"
}

linux_os_publisher = "OpenLogic"
linux_os_offer     = "CentOS"
linux_os_sku       = "8_5-gen2"
linux_os_version   = "latest"

public_key_path  = "~/.ssh/id_rsa.pub"
private_key_path = "~/.ssh/id_rsa"
