resource "azurerm_public_ip" "lb_pip" {
  name                = var.public_ip_name
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  tags                = var.tags
}

resource "azurerm_lb" "n01760616_lb" {
  name                = var.load_balancer_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Standard"
  tags                = var.tags

  frontend_ip_configuration {
    name                 = "PublicIPAddress"
    public_ip_address_id = azurerm_public_ip.lb_pip.id
  }
}

resource "azurerm_lb_backend_address_pool" "lb_pool" {
  loadbalancer_id = azurerm_lb.n01760616_lb.id
  name            = "BackendPool"
}

resource "azurerm_lb_probe" "tcp_probe" {
  loadbalancer_id = azurerm_lb.n01760616_lb.id
  name            = "tcp-probe"
  protocol        = "Tcp"
  port            = var.probe_port
}

resource "azurerm_lb_rule" "lb_rule" {
  loadbalancer_id                = azurerm_lb.n01760616_lb.id
  name                           = "LBRule"
  protocol                       = "Tcp"
  frontend_port                  = var.frontend_port
  backend_port                   = var.backend_port
  frontend_ip_configuration_name = "PublicIPAddress"
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.lb_pool.id]
  probe_id                       = azurerm_lb_probe.tcp_probe.id
}

resource "azurerm_network_interface_backend_address_pool_association" "linux_nic_lb" {
  for_each                = var.linux_nic_ids
  network_interface_id    = each.value
  ip_configuration_name   = "${each.key}-ipconfig"
  backend_address_pool_id = azurerm_lb_backend_address_pool.lb_pool.id
}
