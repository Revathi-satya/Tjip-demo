<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.2 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~>3.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~>3.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [azurerm_app_service_virtual_network_swift_connection.webapp_vnet](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/app_service_virtual_network_swift_connection) | resource |
| [azurerm_linux_web_app.webapp](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/linux_web_app) | resource |
| [azurerm_mssql_database.db](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/mssql_database) | resource |
| [azurerm_mssql_firewall_rule.allow_azure](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/mssql_firewall_rule) | resource |
| [azurerm_mssql_server.sql_server](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/mssql_server) | resource |
| [azurerm_resource_group.rg](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/resource_group) | resource |
| [azurerm_service_plan.app_plan](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/service_plan) | resource |
| [azurerm_subnet.web_subnet](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/subnet) | resource |
| [azurerm_virtual_network.vnet](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_administrator_login"></a> [administrator\_login](#input\_administrator\_login) | Administrator username for the Azure SQL Server | `string` | `"sqladmin"` | no |
| <a name="input_administrator_login_password"></a> [administrator\_login\_password](#input\_administrator\_login\_password) | Administrator password for the Azure SQL Server | `string` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | n/a | `string` | `"West Europe"` | no |
| <a name="input_resource_name"></a> [resource\_name](#input\_resource\_name) | common resource name | `string` | `"tjip-demo"` | no |
| <a name="input_sql_sku_name"></a> [sql\_sku\_name](#input\_sql\_sku\_name) | Sql sku name | `string` | `"basic"` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | provide tag details | `map()` | <pre>{<br/>  "billing": "free account",<br/>  "environment": "smoke",<br/>  "owner": "Revathi",<br/>  "project": "infrastructure-demo"<br/>}</pre> | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_sql_database_name"></a> [sql\_database\_name](#output\_sql\_database\_name) | The name of the Azure SQL Database used by the application. |
| <a name="output_sql_server_name"></a> [sql\_server\_name](#output\_sql\_server\_name) | The name of the Azure SQL Server created for the application database. |
| <a name="output_webapp_url"></a> [webapp\_url](#output\_webapp\_url) | The default hostname URL of the Azure Linux Web App used to access the application. |
<!-- END_TF_DOCS -->