resource "azurerm_virtual_network" "vnet" {
  name = "${var.name_prefix}-vnet"
  address_space = [var.vnet_address_space]
  resource_group_name = var.resource_group
  location = var.location
  tags = var.tags
}

resource "azurerm_subnet" "snet" {
  name = "${var.name_prefix}-snet"
  resource_group_name = var.resource_group
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes = [var.subnet_address_prefix]
}

