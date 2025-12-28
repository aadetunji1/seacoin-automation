resource "azurerm_public_ip" "seacoin_ip" {
  name                = "seacoin-ip"
  location            = azurerm_resource_group.seacoin_rg.location
  resource_group_name = azurerm_resource_group.seacoin_rg.name

  allocation_method = "Static"
  sku               = "Standard"

  zones = ["1"]
}
