
resource "azurerm_service_plan" "app_plan" {
  name                = "${var.resource_name}-asp"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  os_type             = "Linux"
  sku_name            = "B1"
  tags                = var.tags
}

resource "azurerm_linux_web_app" "webapp" {
  name                = "${var.resource_name}-webapp"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  service_plan_id     = azurerm_service_plan.app_plan.id
  tags                = var.tags

  site_config {}

  app_settings = {
    "WEBSITE_RUN_FROM_PACKAGE" = "1"
  }
  connection_string {
    name  = "DatabaseConnection"
    type  = "SQLAzure"
    value = "Server=tcp:${azurerm_mssql_server.sql_server.name}.database.windows.net;Database=${azurerm_mssql_database.db.name};User ID=${var.administrator_login};Password=${var.administrator_login_password};"
  }
}
