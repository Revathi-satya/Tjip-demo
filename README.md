# Azure Web App & SQL Database Infrastructure

This project uses Terraform to provision a secure, integrated environment for a Linux-based web application connected to an Azure SQL Database.



---

## 🏗️ Architecture & Design Decisions

The infrastructure is designed with a focus on connectivity, security, and resource grouping:

* **Resource Grouping**: All resources are logically grouped within a single Resource Group (`azurerm_resource_group`) named using a common prefix `${var.resource_name}-rg` to ensure easy lifecycle management.
* **Web Tier**: 
    * Uses a **Linux Web App** (`azurerm_linux_web_app`) running on a "B1" Basic Service Plan.
    * Configured for **Package Deployment** via the `WEBSITE_RUN_FROM_PACKAGE = "1"` setting to ensure atomic and reliable deployments.
* **Database Tier**: 
    * A **MSSQL Server and Database** are provisioned with a configurable SKU (defaulting to "basic").
    * **Firewall Security**: A firewall rule (`AllowAzureServices`) is included to allow internal Azure services to access the database.
* **Networking**:
    * A **Virtual Network (VNet)** and a dedicated **Subnet** (`10.0.1.0/24`) are created.
    * **VNet Integration**: The web app is integrated into the VNet using a "Swift Connection" and regional VNet delegation for `Microsoft.Web/serverFarms`.
* **Configuration**: Connection strings are automatically injected into the web app's settings, dynamically referencing the SQL server and database credentials.

---

## 📝 Assumptions

The following assumptions were made during the development of this configuration:

1.  **Public Access**: While VNet integration is configured for the Web App, the SQL Server firewall is set to `0.0.0.0`, allowing all Azure-internal traffic. It is assumed that for high-security production, Private Endpoints would be implemented.
2.  **State Management**: It is assumed the user will manage the `terraform.tfstate` file locally or configure a remote backend, as no backend block is defined in the provided files.
3.  **Authentication**: It is assumed the user has a valid Azure Subscription and is authenticated via the Azure CLI (`az login`).
4.  **Naming Uniqueness**: It is assumed that the `resource_name` variable (default: `tjip-smoke`) will be unique enough to satisfy Azure's global naming requirements for SQL Servers and Web Apps.

---

## 🚀 How to Run the Project

### 1. Requirements
* **Terraform/OpenTofu**: Version `>= 1.2`.
* **AzureRM Provider**: Version `~> 3.0`.

### 2. Initialization
Initialize the directory to download the required providers and set up the working environment.

```bash
terraform init
```
### 3. Plan
 Preview changes using your variables file and saving output 

```bash
terraform plan -var-file="prod.tfvars" -out=main.tfplan
```
### 4. Apply
 Execute the deployment using plan file
 ```bash
terraform apply "main.tfplan"
```