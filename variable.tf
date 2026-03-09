variable "location" {
  default = "West Europe"
}
variable "resource_name" {
  type        = string
  description = "common resource name"
  default     = "tjip-smoke"
}
variable "administrator_login" {
  type        = string
  description = "Administrator username for the Azure SQL Server"
  default     = "sqladmin"
}
variable "administrator_login_password" {
  type        = string
  description = "Administrator password for the Azure SQL Server"
  sensitive   = true
}
variable "sql_sku_name" {
  type        = string
  description = "Sql sku name"
  default     = "basic"
}
variable "tags" {
  type        = map()
  description = "provide tag details"
  default     = { 
                  owner       = "Revathi",
                  billing     = "free account"
                  environment = "smoke"
                  project     = "infrastructure-demo" 
                }
}