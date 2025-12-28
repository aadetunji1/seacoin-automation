resource "azurerm_network_security_group" "seacoin_nsg" {
  name                = "seacoin-nsg"
  location            = azurerm_resource_group.seacoin_rg.location
  resource_group_name = azurerm_resource_group.seacoin_rg.name
}
resource "azurerm_network_security_rule" "ssh" {
  name                        = "SSH"
  priority                    = 300
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.seacoin_rg.name
  network_security_group_name = azurerm_network_security_group.seacoin_nsg.name
}

resource "azurerm_network_security_rule" "http" {
  name                        = "Allow-http"
  priority                    = 1000
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "80"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.seacoin_rg.name
  network_security_group_name = azurerm_network_security_group.seacoin_nsg.name
}

resource "azurerm_network_security_rule" "https" {
  name                        = "Allow-https"
  priority                    = 1001
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.seacoin_rg.name
  network_security_group_name = azurerm_network_security_group.seacoin_nsg.name
}
