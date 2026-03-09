# Resource Naming and Location
resource_name = "tjip-prod"
location      = "West Europe"

# SQL Configuration
administrator_login          = "dbadmin_user"
administrator_login_password = "ReplaceWithAStrongPassword123!"
sql_sku_name                 = "S0"

# Tags
tags = {
  environment = "production"
  owner       = "Revathi"
  billing     = "enterprise-account"
  project     = "infrastructure-demo"
}