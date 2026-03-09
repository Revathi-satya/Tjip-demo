output "webapp_url" {
  description = "The default hostname URL of the Azure Linux Web App used to access the application."
  value       = azurerm_linux_web_app.webapp.default_hostname
}

output "sql_server_name" {
  description = "The name of the Azure SQL Server created for the application database."
  value       = azurerm_mssql_server.sql_server.name
}

output "sql_database_name" {
  description = "The name of the Azure SQL Database used by the application."
  value       = azurerm_mssql_database.db.name
}