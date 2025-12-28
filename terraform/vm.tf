resource "azurerm_linux_virtual_machine" "seacoin_vm" {
  name                = "seacoin"
  resource_group_name = azurerm_resource_group.seacoin_rg.name
  location            = azurerm_resource_group.seacoin_rg.location
  size                = "Standard_D2s_v3"
  zone                = "1"

  admin_username = "azureuser"

  network_interface_ids = [
    azurerm_network_interface.seacoin_nic.id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Premium_LRS"
  }

  source_image_reference {
    
  publisher = "canonical"
  offer     = "ubuntu-24_04-lts"
  sku       = "server"
  version   = "latest"
}

  


    secure_boot_enabled = true
   vtpm_enabled        = true
  disable_password_authentication = true

  boot_diagnostics {}

additional_capabilities {
  hibernation_enabled = false
  ultra_ssd_enabled   = false
}


  admin_ssh_key {
    username   = "azureuser"
    public_key = var.ssh_public_key
  }
}
