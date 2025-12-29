# PostgreSQL Flexible Server (existing)
resource "azurerm_postgresql_flexible_server" "seacoin_pg" {
  name                   = "pg-seacoin"
  resource_group_name    = azurerm_resource_group.seacoin_rg.name
  location               = azurerm_resource_group.seacoin_rg.location


  sku_name               = "B_Standard_B2s"
  storage_mb             = 32768

  zone                   = "1"

  administrator_login    = "pgadmin"
  administrator_password = var.pg_admin_password

  public_network_access_enabled = true

  lifecycle {
  ignore_changes = [
    administrator_password
  ]
}

}
