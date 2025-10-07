locals {
tags = {
    environment = "dev"
    project     = "dps"
    owner       = "rajpoot"
}
}
module "azurerm_resource_group" {
    source = "../../modules/azurerm_resource_group"
    resource_group_name = "dps-rg"
    location = "westus"

    tags = local.tags
    }

module "azurerm_kubernetes_cluster" {
    source              = "../../modules/azurerm_kubernetes_cluster"
    depends_on = [ module.azurerm_resource_group ]
    resource_group_name = "dps-rg"
    location            = "westus"
    cluster_name        = "dpsaks01"
    dns_prefix          = "dpsaks"
    node_count          = 2
    vm_size             = "Standard_B2s"
    tags                = local.tags

    }

module "azurerm_acr" {
    source = "../../modules/azurerm_acr"
    depends_on = [ module.azurerm_resource_group ]
    acr_name = "dpsacr12345"
    resource_group_name = "dps-rg"
    location = "westus"
    tags = local.tags
}

module "azurerm_key_vault" {
    source = "../../modules/azurerm_key_vault"
    depends_on = [ module.azurerm_resource_group ]
    kv_name = "dps-kv"
    resource_group_name = "dps-rg"
    location = "westus"
    tags = local.tags
}

module "azurerm_mssql_server" {
    source = "../../modules/azurerm_sql_server"
    depends_on = [ module.azurerm_resource_group ]
    sql_server_name = "dpssql01"
    resource_group_name = "dps-rg"
    location = "westus"
    administrator_login = "sqladmin"
    administrator_login_password = "admin@112"
    tags = local.tags
  
}

module "azurerm_sql_database" {
    source = "../../modules/azurerm_sql_database"
    depends_on = [ module.azurerm_mssql_server ]
    sql_db_name = "dpsdb01"
    server_id = module.azurerm_mssql_server.sql_server_id
    max_size_gb = "2"
    tags = local.tags
}

