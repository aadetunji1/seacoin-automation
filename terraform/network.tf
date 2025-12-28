resource "azurerm_virtual_network" "seacoin_vnet" {
  name                = "seacoin-vnet"
  location            = azurerm_resource_group.seacoin_rg.location
  resource_group_name = azurerm_resource_group.seacoin_rg.name

  address_space = ["10.0.0.0/16"]
}
resource "azurerm_subnet" "seacoin_subnet" {
  name                 = "default"
  resource_group_name  = azurerm_resource_group.seacoin_rg.name
  virtual_network_name = azurerm_virtual_network.seacoin_vnet.name

  address_prefixes = ["10.0.0.0/24"]
}
