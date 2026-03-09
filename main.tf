resource "azurerm_resource_group" "rg" {
  name     = "${var.resource_name}-rg"
  location = var.location
  tags     = var.tags
}
