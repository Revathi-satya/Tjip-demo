resource "azurerm_mssql_server" "sql_server" {
  name                = "${var.resource_name}-sql-srv"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  version             = "12.0"
  tags                = var.tags

  administrator_login          = var.administrator_login
  administrator_login_password = var.administrator_login_password
}
resource "azurerm_mssql_database" "db" {
  name      = "${var.resource_name}-db"
  server_id = azurerm_mssql_server.sql_server.id
  sku_name  = var.sql_sku_name
  tags      = var.tags
}
resource "azurerm_mssql_firewall_rule" "allow_azure" {
  name             = "AllowAzureServices"
  server_id        = azurerm_mssql_server.sql_server.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}
