## VNETS ##
resource "azurerm_virtual_network" "test-vnet" {
  name                = "test-vnet"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

resource "azurerm_virtual_network" "test-vnet2" {
  name                = "test-vnet2"
  address_space       = ["10.1.0.0/16"]
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

## Subnets ##

resource "azurerm_subnet" "default" {
  name                 = "default"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.test-vnet.name
  address_prefixes     = ["10.0.0.0/24"]
}

resource "azurerm_subnet" "test1" {
  name                 = "test1"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.test-vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_subnet" "test2" {
  name                 = "test2"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.test-vnet.name
  address_prefixes     = ["10.0.2.0/24"]
}



## Vnet Peering ##
resource "azurerm_virtual_network_peering" "test-vnet2-to-test-vnet" {
  name                      = "test-vnet2-to-test-vnet"
  resource_group_name       = azurerm_resource_group.rg.name
  virtual_network_name      = azurerm_virtual_network.test-vnet.name
  remote_virtual_network_id = azurerm_virtual_network.test-vnet2.id
  allow_forwarded_traffic   = true
  local_subnet_names        = []
  remote_subnet_names       = []
  only_ipv6_peering_enabled = false
}

resource "azurerm_virtual_network_peering" "test-vnet-to-test-vnet2" {
  name                      = "test-vnet-to-test-vnet2" 
  resource_group_name       = azurerm_resource_group.rg.name
  virtual_network_name      = azurerm_virtual_network.test-vnet2.name
  remote_virtual_network_id = azurerm_virtual_network.test-vnet.id
  allow_forwarded_traffic   = true
  local_subnet_names        = []
  remote_subnet_names       = []
  only_ipv6_peering_enabled = false
}