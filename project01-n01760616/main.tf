module "rgroup_n01760616" {
  source = "./modules/rgroup-n01760616"

  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = local.common_tags
}

module "network_n01760616" {
  source = "./modules/network-n01760616"

  resource_group_name = module.rgroup_n01760616.resource_group_name
  location            = var.location
  tags                = local.common_tags
}

module "common_n01760616" {
  source = "./modules/common-n01760616"

  resource_group_name = module.rgroup_n01760616.resource_group_name
  location            = var.location
  tags                = local.common_tags
}

module "vmlinux_n01760616" {
  source = "./modules/vmlinux-n01760616"

  resource_group_name                   = module.rgroup_n01760616.resource_group_name
  location                              = var.location
  subnet_id                             = module.network_n01760616.subnet_id
  storage_account_primary_blob_endpoint = module.common_n01760616.storage_account_primary_blob_endpoint
  linux_vms                             = var.linux_vms
  linux_os_publisher                    = var.linux_os_publisher
  linux_os_offer                        = var.linux_os_offer
  linux_os_sku                          = var.linux_os_sku
  linux_os_version                      = var.linux_os_version
  public_key_path                       = var.public_key_path
  private_key_path                      = var.private_key_path
  tags                                  = local.common_tags
}

module "vmwindows_n01760616" {
  source = "./modules/vmwindows-n01760616"

  resource_group_name                   = module.rgroup_n01760616.resource_group_name
  location                              = var.location
  subnet_id                             = module.network_n01760616.subnet_id
  storage_account_primary_blob_endpoint = module.common_n01760616.storage_account_primary_blob_endpoint
  tags                                  = local.common_tags
}

module "datadisk_n01760616" {
  source = "./modules/datadisk-n01760616"

  resource_group_name = module.rgroup_n01760616.resource_group_name
  location            = var.location
  tags                = local.common_tags

  data_disks = merge(
    {
      for name, id in module.vmlinux_n01760616.linux_vm_ids :
      "${name}-datadisk" => id
    },
    {
      for name, id in module.vmwindows_n01760616.windows_vm_ids :
      "${name}-datadisk" => id
    }
  )
}

module "loadbalancer_n01760616" {
  source = "./modules/loadbalancer-n01760616"

  resource_group_name = module.rgroup_n01760616.resource_group_name
  location            = var.location
  tags                = local.common_tags

  linux_nic_ids = module.vmlinux_n01760616.linux_nic_ids
}

module "database_n01760616" {
  source = "./modules/database-n01760616"

  resource_group_name = module.rgroup_n01760616.resource_group_name
  location            = var.location
  tags                = local.common_tags
}

# Phase 1 Step 5: run Ansible against all linux inventory hosts after VMs and disks exist.
resource "null_resource" "ansible_linux" {
  depends_on = [
    module.vmlinux_n01760616,
    module.datadisk_n01760616,
  ]

  triggers = {
    linux_vms = join(",", keys(module.vmlinux_n01760616.linux_vm_ids))
  }

  provisioner "local-exec" {
    working_dir = "${path.root}/../project02-n01760616"
    command     = "ansible-playbook n01760616-playbook.yaml"
  }
}
