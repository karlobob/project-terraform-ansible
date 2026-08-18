resource "null_resource" "linux_provisioner" {
  for_each = var.linux_vms

  depends_on = [
    azurerm_linux_virtual_machine.linux_vm,
    azurerm_virtual_machine_extension.network_watcher,
  ]

  connection {
    type        = "ssh"
    user        = var.admin_username
    private_key = file(pathexpand(var.private_key_path))
    host        = azurerm_linux_virtual_machine.linux_vm[each.key].public_ip_address
  }

  provisioner "remote-exec" {
    inline = [
      "sudo sed -i 's/^mirrorlist=/#mirrorlist=/g' /etc/yum.repos.d/*.repo",
      "sudo sed -i 's|^#baseurl=|baseurl=|g' /etc/yum.repos.d/*.repo",
      "sudo sed -i 's/mirror.centos.org/vault.centos.org/g' /etc/yum.repos.d/*.repo",
      "sudo sed -i 's/\\$contentdir\\/\\$releasever/8.5.2111/g' /etc/yum.repos.d/*.repo",
      "sudo dnf clean all",
      "sudo dnf makecache --refresh",
      "/usr/bin/hostname"
    ]
  }
}
