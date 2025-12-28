# NIC for the VM
resource "azurerm_network_interface" "seacoin_nic" {
  name                = "seacoin670_z1"
  location            = azurerm_resource_group.seacoin_rg.location
  resource_group_name = azurerm_resource_group.seacoin_rg.name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = azurerm_subnet.seacoin_subnet.id
    private_ip_address_allocation = "Dynamic"

    # This will be created/imported next (seacoin-ip)
    public_ip_address_id = azurerm_public_ip.seacoin_ip.id
  }
}

# Attach NSG to the NIC (separate resource)
resource "azurerm_network_interface_security_group_association" "seacoin_nic_nsg" {
  network_interface_id      = azurerm_network_interface.seacoin_nic.id
  network_security_group_id = azurerm_network_security_group.seacoin_nsg.id
}
