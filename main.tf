terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.55.0"
    }
  }

  required_version = ">= 1.1.0"
}

# Providers
provider "azurerm" {
  alias           = "hub"
  features        {}
  subscription_id = "516472da-204a-4d05-bd13-fbfccd593a4a" 
}

provider "azurerm" {
  features        {}
  subscription_id = "b5a427bd-21a2-4c10-af01-9443d586d508"  
}

data "azurerm_private_dns_zone" "azurewebsites_dns_zone_hub" {
  name                = "privatelink.azurewebsites.net"
  resource_group_name = "ed-con-rg-network"
  provider            = azurerm.hub
}

data "azurerm_private_dns_zone" "blob_dns_zone_hub" {
  name                = "privatelink.blob.core.windows.net"
  resource_group_name = "ed-con-rg-network"
  provider            = azurerm.hub
}

data "azurerm_private_dns_zone" "file_dns_zone_hub" {
  name                = "privatelink.file.core.windows.net"
  resource_group_name = "ed-con-rg-network"
  provider            = azurerm.hub
}

data "azurerm_private_dns_zone" "vault_dns_zone_hub" {
  name                = "privatelink.vaultcore.azure.net"
  resource_group_name = "ed-con-rg-network"
  provider            = azurerm.hub
}

data "azurerm_private_dns_zone" "mongo_dns_zone_hub" {
  name                = "privatelink.mongo.cosmos.azure.com"
  resource_group_name = "ed-con-rg-network"
  provider            = azurerm.hub
}

variable "location" {
  default = "eastus2"
}

variable "resource_group_name" {
  default = "ed-dev-test-rg-appgw-cmer-portal-prog"
}

# locals {
#   function_cliente_contrato_app_id        = length(module.function_cliente_contrato) > 0 ? module.function_cliente_contrato[0].function_app_id : null
#   function_usuario_auth_app_id            = length(module.function_usuario_auth) > 0 ? module.function_usuario_auth[0].function_app_id : null
#   function_consumo_gas_app_id             = length(module.function_consumo_gas) > 0 ? module.function_consumo_gas[0].function_app_id : null
#   function_supridor_contrato_app_id       = length(module.function_supridor_contrato) > 0 ? module.function_supridor_contrato[0].function_app_id : null
#   function_suprimento_gas_app_id          = length(module.function_suprimento_gas) > 0 ? module.function_suprimento_gas[0].function_app_id : null
#   function_protocolo_relatorio_app_id     = length(module.function_protocolo_relatorio) > 0 ? module.function_protocolo_relatorio[0].function_app_id : null
#   function_notificacao_app_id             = length(module.function_notificacao) > 0 ? module.function_notificacao[0].function_app_id : null
#   function_comentario_app_id              = length(module.function_comentario) > 0 ? module.function_comentario[0].function_app_id : null
#   function_transporte_app_id              = length(module.function_transporte) > 0 ? module.function_transporte[0].function_app_id : null
#   function_adiciona_contrato_fila_app_id  = length(module.function_adiciona_contrato_fila) > 0 ? module.function_adiciona_contrato_fila[0].function_app_id : null
#   function_envio_email_fila_app_id        = length(module.function_envio_email_fila) > 0 ? module.function_envio_email_fila[0].function_app_id : null
# }

resource "azurerm_app_service_virtual_network_swift_connection" "vnet-integration" {
  count = var.enable_vnet_integration ? 1 : 0
  app_service_id = var.app_service_id
  subnet_id      = var.subnet_id_integration
}

# data "azurerm_resource_group" "synapse_rg" {
#   name = "ed-dev-test-rg-cmer-data"
# }

# resource "azurerm_app_service_virtual_network_swift_connection" "prog_automatica_integration" {
#   count = var.business == "cmer" || var.business == "cmqa" ? 1 : 0
#   app_service_id = data.azurerm_app_service_virtual_network_swift_connection.azurerm_app_service_virtual_network_swift_connection
#   subnet_id      = data.azurerm_subnet.snet_portal_prog.id
# }

resource "azurerm_resource_group" "rg" {
  name     = "ed-${var.env}-rg-${var.app}-${var.business}"
  location = var.regiao

  tags = {
    BusinessUnit = "Holding"
    Owner        = "TI"
    SolutionName = "Application Gateway"
    Env          = upper(var.env == "con" ? "dev-test" : upper(var.env))
  }
}

resource "azurerm_user_assigned_identity" "mi_agw" {
  name                = "ed-${var.env}-id-${var.app}-01"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
}

#-----------
# Networking
#-----------

data "azurerm_subnet" "snet_portal_prog" {
  name = "snet-pvte01"
  virtual_network_name = var.env == "infra" ? "ed-${var.env_vnet}-vnet-${var.env}-apps-use2" : var.env == "cmer" ? "ed-${var.env_vnet}-vnet-${var.env}-use2-001" : "ed-${var.env_vnet}-vnet-dev-use2-001"
  resource_group_name  = "ed-${var.env}-rg-network"
}
 
data "azurerm_subnet" "snet-portal-integration" {
  name = "snet-app-portal-prog-integration"
  virtual_network_name = var.env == "infra" ? "ed-${var.env_vnet}-vnet-${var.env}-apps-use2" : var.env == "cmer" ? "ed-${var.env_vnet}-vnet-${var.env}-use2-001" : "ed-${var.env_vnet}-vnet-dev-use2-001"
  resource_group_name  = "ed-${var.env}-rg-network"
}


#-----------
# Private DNS ZONES con
#-----------
data "azurerm_private_dns_zone" "private_dns_zone_con" {
  name                = "privatelink.azurewebsites.net"
    resource_group_name = "ed-con-rg-network"
    provider            = azurerm.hub
}

data "azurerm_private_dns_zone" "private_dns_zone_blob_con" {
  name                = "privatelink.blob.core.windows.net"
  resource_group_name = "ed-con-rg-network"
  provider            = azurerm.hub
}

data "azurerm_private_dns_zone" "private_dns_zone_queue_con" {
  name                = "privatelink.queue.core.windows.net"
  resource_group_name = "ed-con-rg-network"
  provider            = azurerm.hub
}

data "azurerm_private_dns_zone" "private_dns_zone_mongo_con" {
  name                = "privatelink.mongo.cosmos.azure.com"
  resource_group_name = "ed-con-rg-network"
  provider            = azurerm.hub
}

data "azurerm_private_dns_zone" "private_dns_zone_table_con" {
  name                = "privatelink.table.core.windows.net"
  resource_group_name = "ed-con-rg-network"
  provider            = azurerm.hub
}

data "azurerm_private_dns_zone" "private_dns_zone_file_con" {

  name                = "privatelink.file.core.windows.net"
  resource_group_name = "ed-con-rg-network"
  provider            = azurerm.hub
}

data "azurerm_private_dns_zone" "private_dns_zone_kv_con" {
  name                = "privatelink.vaultcore.azure.net"
  resource_group_name = "ed-con-rg-network"
  provider            = azurerm.hub
}

resource "azurerm_resource_group" "synapse_rg" {
  name     = "ed-${var.env}-rg-${var.app}-data-ptl"
  location = var.location
}

resource "azurerm_storage_account" "synapse_storage" {
  name                     = "synapsedevstorageptl"
  resource_group_name                   = azurerm_resource_group.synapse_rg.name
  location                              = azurerm_resource_group.synapse_rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  is_hns_enabled           = true

  identity {
    type = "SystemAssigned"
  }
}

resource "azurerm_storage_data_lake_gen2_filesystem" "synapse" {
  name               = "synapse"
  storage_account_id = azurerm_storage_account.synapse_storage.id
}

resource "azurerm_synapse_workspace" "synapse_workspace" {
  name                                  = "ed-${var.env}-${var.app}-data-ptl"
  resource_group_name                   = azurerm_resource_group.synapse_rg.name
  location                              = azurerm_resource_group.synapse_rg.location
  storage_data_lake_gen2_filesystem_id = azurerm_storage_data_lake_gen2_filesystem.synapse.id
  sql_administrator_login              = "adminuser"
  sql_administrator_login_password     = "SuperSecretPassword123!"
  identity {
    type = "SystemAssigned"
  }
  tags = {
    env  = var.env
    team = "plataforma"
  }
}

data "azurerm_client_config" "current" {}

#----------------
# Azure Key Vault
#----------------
module "key_vault" {
  source = "./modules/key_vault"

  env = var.env
  business = var.business
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_kv_con.id
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  key_vault_name = var.key_vault_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  tenant_id = data.azurerm_client_config.current.tenant_id
  object_id = data.azurerm_client_config.current.object_id 
  tags = var.tags
}

module "akv_policy_synapse" {
  source = "./modules/key_vault_policy"
  kv_id = module.key_vault.azurerm_key_vault_out_key_vault_id
  tenant_id = data.azurerm_client_config.current.tenant_id
  object_id = azurerm_synapse_workspace.synapse_workspace.identity[0].principal_id
}


#--------------
# Storage Account
#--------------
module "storage-account" {
  source = "./modules/storage-account"

  name = var.stg_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  tags = var.tags
  env = var.env
  business = var.business
  private-dns-zone = data.azurerm_private_dns_zone.private_dns_zone_blob_con.id
  private-dns-zone-queue = data.azurerm_private_dns_zone.private_dns_zone_queue_con.id
  private-dns-zone-table = data.azurerm_private_dns_zone.private_dns_zone_table_con.id
  private-dns-zone-file = data.azurerm_private_dns_zone.private_dns_zone_file_con.id
  subnet-id = data.azurerm_subnet.snet_portal_prog.id
}

#--------------
# Log Analytics
#--------------

module "log_analytics" {
  source = "./modules/log_analytics"
  log_analytics_name = var.log_analytics_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  tags = var.tags
  
}

#--------------
# App Insights
#--------------
module "app-insights" {
  source = "./modules/app-insights"

  insights_name = var.insights_name
  insights_type = var.insights_type
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  workspace_id = module.log_analytics.workspace_id
  tags = var.tags
}

resource "azurerm_service_plan" "asp_func_001" {
  name                = var.asp_func_001
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  os_type             = "Linux"
  sku_name            = var.asp_plan_func
  tags = var.tags
}

resource "azurerm_service_plan" "asp_webapp" {
  name                = var.asp_webapp
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  os_type             = "Linux"
  sku_name            = var.asp_plan_webapp
  tags = var.tags
}


#--------------
# CDN
#--------------
module "cdn" {
  source = "./modules/cdn"

  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location

  cdn_profile_name =  var.cdn_profile_name
  cdn_endpoint_name = var.cdn_endpoint_name
  storage_account_name = var.cdn_stg_acc_name
  storage_container_name = var.cdn_stg_cont_name
  env = var.env
  business = var.business
  private-dns-zone = data.azurerm_private_dns_zone.private_dns_zone_blob_con.id
  subnet-id = data.azurerm_subnet.snet_portal_prog.id
  tags = var.tags
  
}


#-----------
# Cosmos db
#-----------

# resource "azurerm_resource_group" "shared_rg" {
#   name     = "ed-portal-shared-rg" 
#   location = "eastus2"
# }

module "cosmosdb" {
  source = "./modules/cosmosdb"

  # business = ""
  shared_rg    = var.shared_rg
  location = var.location
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_mongo_con.id
  cosmosdb_name = var.cosmosdb_account
  tags = var.tags

}

# Create Key Vault Secret CosmosDb
resource "azurerm_key_vault_secret" "secret_cosmosdb" {
  name         = "cosmos-str"
  value        = module.cosmosdb.connection_str
  # key_vault_id = module.key_vault.azurerm_key_vault_out_key_vault_id
  key_vault_id = var.object_id
}


#--------------
# Database Parametro dados
#--------------
resource "azurerm_cosmosdb_mongo_database" "database_parametro_dados" {
  name = "parametrodados"
  resource_group_name = var.shared_rg
  account_name        = module.cosmosdb.cosmosdb_account_name
}


#--------------
# Function app Cliente Contrato
#--------------
module "function_cliente_contrato" {
  source = "./modules/function-app"

  app_name = "cliente-contrato"
  #app_service_id = local.function_cliente_contrato_app_id
  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_cliente_contrato

  function_app_name = var.func_cliente_contrato_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags

   site_config_cors = [
    "https://${var.app_cliente_name}.azurewebsites.net",
    "https://${var.app_backoffice_name}.azurewebsites.net",
    "https://${var.func_adiciona_contrato_name}.azurewebsites.net",
    "https://${var.func_protocolo_fila_name}.azurewebsites.net",
    "https://${var.func_historico_dados_fila_name}.azurewebsites.net",
    "https://${var.func_suprimento_gas_name}.azurewebsites.net",
    "https://${var.func_supridor_contrato_name}.azurewebsites.net"
  ]

  func_app_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string

    APP_BUSINESS = var.business
    APP_LIMITE_TERMINAL = var.limite_regaseificacao_terminal

    STRING_CONNECTION = module.cosmosdb.connection_str
    DB_NAME = var.db_name_cliente_contrato
    DB_NAME_USUARIO = var.db_name_usuario_cliente_contrato
    DB_NAME_HISTORICO = var.db_name_historico_cliente_contrato

    IBGE_BASE_URL = var.ibge_base_url_cliente_contrato
    VIA_CEP_BASE_URL = var.via_cep_base_url_cliente_contrato

    AZURE_CONNECTION_STRING = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY = module.storage-account.primary_access_key
    AZURE_TENANT_ID = var.azure_tenant_id_non_prod

    JWT_SECRET = var.jwt_secret

    WEBSITE_TIME_ZONE = "Etc/UTC"

    # FEATURE_TOGGLE_API_URL = var.api_feature_toggle_url_cliente
  }

  depends_on = [module.cosmosdb]
}


#--------------
# Database Cliente Contrato
#--------------
resource "azurerm_cosmosdb_mongo_database" "database_cliente_contrato" {
  name = var.db_name_cliente_contrato
  resource_group_name = var.shared_rg
  account_name        = module.cosmosdb.cosmosdb_account_name
}


#--------------
# Function app Usuario Auth
#--------------
module "function_usuario_auth" {
  source = "./modules/function-app"
  #app_service_id = local.function_usuario_auth_app_id
  app_name = "usuario-auth"
  business = var.business
  env = var.env

  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_usuario_auth

  function_app_name = var.func_usuario_auth_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags

  site_config_cors = [
    "https://${var.app_cliente_name}.azurewebsites.net",
    "https://${var.app_backoffice_name}.azurewebsites.net"    
  ]

  func_app_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string

    STRING_CONNECTION = module.cosmosdb.connection_str
    DB_NAME = var.db_name_usuario_auth
    DB_NAME_CLIENTE = var.db_name_usuario_auth_cliente

    AZURE_CONNECTION_STRING = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY = module.storage-account.primary_access_key
    AZURE_TENANT_ID = var.azure_tenant_id_non_prod
    
    JWT_SECRET = var.jwt_secret
    JWT_EXPIRES_IN = var.jwt_expires_in
    
    WEBSITE_TIME_ZONE = "Etc/UTC"

    FEATURE_TOGGLE_API_URL = var.api_feature_toggle_url_usuario

    MOCK_AUTH = (var.business == "cmqa" || var.business == "trqa") ? var.mock_auth_qa : false
  }
  
  depends_on = [module.cosmosdb]
}

#--------------
# Database Usuario Auth
#--------------
resource "azurerm_cosmosdb_mongo_database" "database_usuario_auth" {
  name = var.db_name_usuario_auth
  resource_group_name = var.shared_rg
  account_name        = module.cosmosdb.cosmosdb_account_name
}

#--------------
# Function app Consumo Gas
#--------------
module "function_consumo_gas" {
  source = "./modules/function-app"
  #app_service_id = module.function_consumo_gas_app_id
  app_name = "consumo-gas"
  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_consumo_gas


  function_app_name = var.func_consumo_gas_name

  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags
  
   site_config_cors = [
    "https://${var.app_cliente_name}.azurewebsites.net",
    "https://${var.app_backoffice_name}.azurewebsites.net",
    "https://${var.func_adiciona_contrato_name}.azurewebsites.net",
    "https://${var.func_protocolo_fila_name}.azurewebsites.net",
    "https://${var.func_historico_dados_fila_name}.azurewebsites.net",
    "https://${var.func_suprimento_gas_name}.azurewebsites.net",
    "https://${var.func_supridor_contrato_name}.azurewebsites.net"
  ]

  func_app_settings = {
    APP_BUSINESS = var.business

    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string

    STRING_CONNECTION = module.cosmosdb.connection_str
    
    DB_NAME = var.db_name_consumo_gas
    DB_NAME_PROTOCOLO= var.db_name_protocolo_consumo_gas
    DB_NAME_USUARIO=var.db_name_usuario_consumo_gas
    DB_NAME_HISTORICO=var.db_name_historico_consumo_gas
    DB_NAME_CLIENTE=var.db_name_cliente_consumo_gas
    DB_NAME_PARAMETROS=var.db_name_parametros_cosumo_gas

    EMAIL_DOMINIOS_PERMITIDOS=var.email_dominios_permitidos_consumo_gas

    FT_SMALL_SCALE = var.ft_small_scale

    API_INVENTARIO_URL=var.api_inventario_url_consumo_gas

    AZURE_CONNECTION_STRING = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY = module.storage-account.primary_access_key
    AZURE_TENANT_ID = var.azure_tenant_id_non_prod
    
    APP_LIMITE_TERMINAL = var.limite_regaseificacao_terminal

    JWT_SECRET = var.jwt_secret

    WEBSITE_TIME_ZONE = "Etc/UTC"

    BLOB_STORAGE_ACCOUNT_NAME=var.stg_name_consumo_gas
    BLOB_STORAGE_CONTAINER_NAME=var.stg_container_name_consumo_gas
    BLOB_STORAGE_ACCOUNT_KEY=module.storage-account.primary_access_key

    FEATURE_TOGGLE_API_URL = var.api_feature_toggle_url_consumo_gas

  }

  depends_on = [module.cosmosdb]
}

#--------------
# Database Consumo Gas
#--------------
resource "azurerm_cosmosdb_mongo_database" "database_consumo_gas" {
  name = var.db_name_consumo_gas
  resource_group_name = var.shared_rg
  account_name        = module.cosmosdb.cosmosdb_account_name
}



#--------------
# Function app Supridor Contrato
#--------------

locals{
    supridor_settings = {
      APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
      APPINSIGHTS_STRING = module.app-insights.appi_connection_string
      APP_BUSINESS = var.business
      STRING_CONNECTION = module.cosmosdb.connection_str
      DB_NAME = var.db_name_supridor_contrato
      AZURE_CONNECTION_STRING = module.storage-account.primary_connection_string
      AZURE_ACCESS_KEY = module.storage-account.primary_access_key
      AZURE_TENANT_ID = var.azure_tenant_id_non_prod
      JWT_SECRET = var.jwt_secret
      WEBSITE_TIME_ZONE = "Etc/UTC"
      FEATURE_TOGGLE_API_URL = var.api_feature_toggle_url_supridor
    
  }
}

module "function_supridor_contrato" {
  count = var.business == "cmer" ? 1 : var.business == "cmqa" ? 1 : 0
  source = "./modules/function-app"
  #app_service_id = local.function_supridor_contrato_app_id
  app_name = "supridor-contrato"
  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_supridor_contrato

  function_app_name = var.func_supridor_contrato_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags

  site_config_cors = [
    "https://${var.app_cliente_name}.azurewebsites.net",
    "https://${var.app_backoffice_name}.azurewebsites.net",
    "https://${var.func_adiciona_contrato_name}.azurewebsites.net",
    "https://${var.func_protocolo_fila_name}.azurewebsites.net",
    "https://${var.func_historico_dados_fila_name}.azurewebsites.net",
    "https://${var.func_suprimento_gas_name}.azurewebsites.net",
  ]
  
  func_app_settings = local.supridor_settings
  depends_on = [module.cosmosdb]
}

#--------------
# Database Supridor Contrato
#--------------
resource "azurerm_cosmosdb_mongo_database" "database_supridor_contrato" {
  name = var.db_name_supridor_contrato
  resource_group_name = var.shared_rg
  account_name        = module.cosmosdb.cosmosdb_account_name
}

#--------------
# Function app Suprimento Gas
#--------------
locals {
  suprimento_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string
    APP_BUSINESS = var.business
    STRING_CONNECTION = module.cosmosdb.connection_str
    DB_NAME = var.db_name_suprimento_gas
    DB_NAME_SUPRIDOR = var.db_name_suprimento_gas_supridor
    DB_NAME_TRANSPORTE = var.db_name_suprimento_gas_transporte
    AZURE_CONNECTION_STRING = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY = module.storage-account.primary_access_key
    AZURE_TENANT_ID = var.azure_tenant_id_non_prod  
    JWT_SECRET = var.jwt_secret
    WEBSITE_TIME_ZONE = "Etc/UTC"
    FEATURE_TOGGLE_API_URL = var.api_feature_toggle_url_suprimento_gas
    
  }
}

module "function_suprimento_gas" {
  count = var.business == "cmer" ? 1 : var.business == "cmqa" ? 1 : 0
  source = "./modules/function-app"
  #app_service_id = local.function_suprimento_gas_app_id
  app_name = "suprimento"
  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_suprimento

  function_app_name = var.func_suprimento_gas_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags

  site_config_cors = [
    "https://${var.app_cliente_name}.azurewebsites.net",
    "https://${var.app_backoffice_name}.azurewebsites.net",
    "https://${var.func_adiciona_contrato_name}.azurewebsites.net",
    "https://${var.func_protocolo_fila_name}.azurewebsites.net",
    "https://${var.func_historico_dados_fila_name}.azurewebsites.net",
    "https://${var.func_supridor_contrato_name}.azurewebsites.net"
  ]
  
   func_app_settings = local.suprimento_settings
  depends_on = [module.cosmosdb]
}


#--------------
# Database Suprimento Gas
#--------------
resource "azurerm_cosmosdb_mongo_database" "database_suprimento_gas" {
  name = var.db_name_suprimento_gas
  resource_group_name = var.shared_rg
  account_name        = module.cosmosdb.cosmosdb_account_name
}

#--------------
# Function app Protocolo Relatorio
#--------------
module "function_protocolo_relatorio" {
  source = "./modules/function-app"
  #app_service_id = local.function_protocolo_relatorio_app_id
  app_name = "relatorio-protocolo"
  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_relatorio_protocolo

  function_app_name = var.func_protocolo_relatorio_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags

  site_config_cors = [
    "https://${var.app_cliente_name}.azurewebsites.net",
    "https://${var.app_backoffice_name}.azurewebsites.net",
    "https://${var.func_adiciona_contrato_name}.azurewebsites.net",
    "https://${var.func_protocolo_fila_name}.azurewebsites.net",
    "https://${var.func_historico_dados_fila_name}.azurewebsites.net"
  ]

  func_app_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string

    APP_BUSINESS = var.business

    STRING_CONNECTION = module.cosmosdb.connection_str
    DB_NAME = var.db_name_protocolo_relatorio
    DB_NAME_REPORT = var.db_name_protocolo_relatorio_report
    DB_NAME_COMENTARIO = var.db_name_protocolo_relatorio_comentario
    DB_NAME_USUARIO = var.db_name_protocolo_relatorio_usuario
    DB_NAME_CLIENTE = var.db_name_protocolo_relatorio_cliente

    AZURE_CONNECTION_STRING = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY = module.storage-account.primary_access_key
    AZURE_TENANT_ID = var.azure_tenant_id_non_prod

    JWT_SECRET = var.jwt_secret

    WEBSITE_TIME_ZONE = "Etc/UTC"

    FEATURE_TOGGLE_API_URL = var.api_feature_toggle_url_protocolo
    
  }

  depends_on = [module.cosmosdb]
}

#--------------
# Database Protocolo Relatorio
#--------------
resource "azurerm_cosmosdb_mongo_database" "database_protocolo_relatorio" {
  name = var.db_name_protocolo_relatorio
  resource_group_name = var.shared_rg
  account_name        = module.cosmosdb.cosmosdb_account_name
}

#--------------
# Function app Notificacao
#--------------
module "function_notificacao" {
  source = "./modules/function-app"
  #app_service_id = local.function_notificacao_app_id
  app_name = "notificacao"
  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_notificacao

  function_app_name = var.func_notificacao_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags

   site_config_cors = [
    "https://${var.app_cliente_name}.azurewebsites.net",
    "https://${var.app_backoffice_name}.azurewebsites.net"
  ]

  func_app_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string

    APP_BUSINESS = var.business

    STRING_CONNECTION = module.cosmosdb.connection_str
    DB_NAME = var.db_name_notificacao
    DB_NAME_CLIENTE = var.db_name_cliente_notificacao
    CONTACT_US_EMAILS = var.contact_us_emails_notificacao

    AZURE_CONNECTION_STRING = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY = module.storage-account.primary_access_key
    AZURE_TENANT_ID = var.azure_tenant_id_non_prod

    JWT_SECRET = var.jwt_secret

    WEBSITE_TIME_ZONE = "Etc/UTC"

    FEATURE_TOGGLE_API_URL = var.api_feature_toggle_url_notificacao
  }

  depends_on = [module.cosmosdb]
}


#--------------
# Database Notificacao
#--------------
resource "azurerm_cosmosdb_mongo_database" "database_notificacao" {
  name = var.db_name_notificacao
  resource_group_name = var.shared_rg
  account_name        = module.cosmosdb.cosmosdb_account_name
}


#--------------
# Function app Comentario
#--------------
module "function_comentario" {
  source = "./modules/function-app"
  #app_service_id = local.function_comentario_app_id
  app_name = "comentario"
  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_comentario

  function_app_name = var.func_comentario_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags

   site_config_cors = [
    "https://${var.app_cliente_name}.azurewebsites.net",
    "https://${var.app_backoffice_name}.azurewebsites.net"
  ]

  func_app_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string

    APP_BUSINESS = var.business

    STRING_CONNECTION = module.cosmosdb.connection_str
    DB_NAME = var.db_name_comentario

    AZURE_CONNECTION_STRING = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY = module.storage-account.primary_access_key
    AZURE_TENANT_ID = var.azure_tenant_id_non_prod

    BLOB_STORAGE_ACCOUNT_NAME=var.stg_name_comentario
    BLOB_STORAGE_CONTAINER_NAME=var.stg_container_name_comentario
    BLOB_STORAGE_ACCOUNT_KEY=module.storage-account.primary_access_key

    JWT_SECRET = var.jwt_secret

    WEBSITE_TIME_ZONE = "Etc/UTC"

    FEATURE_TOGGLE_API_URL = var.api_feature_toggle_url_comentario
  }

  depends_on = [module.cosmosdb]
}


#--------------
# Function app Transporte
#--------------
locals {
  transporte_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string
    APP_BUSINESS = var.business
    STRING_CONNECTION = module.cosmosdb.connection_str
    DB_NAME = var.db_name_transporte
    AZURE_CONNECTION_STRING = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY = module.storage-account.primary_access_key
    AZURE_TENANT_ID = var.azure_tenant_id_non_prod
    JWT_SECRET = var.jwt_secret
    WEBSITE_TIME_ZONE = "Etc/UTC"
    FEATURE_TOGGLE_API_URL = var.api_feature_toggle_url_transporte
    
  }
}

module "function_transporte" {
  count = var.business == "cmer" ? 1 : var.business == "cmqa" ? 1 : 0
  source = "./modules/function-app"
  #app_service_id = local.function_transporte_app_id
  app_name = "transporte"
  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_transporte

  function_app_name = var.func_transporte_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags

   site_config_cors = [
    "https://${var.app_cliente_name}.azurewebsites.net",
    "https://${var.app_backoffice_name}.azurewebsites.net"
  ]
 
  func_app_settings = local.transporte_settings
  depends_on = [module.cosmosdb]
}


#--------------
# Function app Adiciona Contrato Fila
#--------------
module "function_adiciona_contrato_fila" {
  source = "./modules/function-app"
  #app_service_id = local.function_adiciona_contrato_fila_app_id
  app_name = "adiciona-contrato"
  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_adiciona_contrato

  function_app_name = var.func_adiciona_contrato_name

  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags
  
  site_config_cors = [
    "https://${module.function_cliente_contrato.function_app_name}.azurewebsites.net",
    "https://${module.function_consumo_gas.function_app_name}.azurewebsites.net",
    "https://${var.func_supridor_contrato_name}.azurewebsites.net",
    "https://${var.func_protocolo_fila_name}.azurewebsites.net",
    "https://${var.func_historico_dados_fila_name}.azurewebsites.net",
    "https://${var.func_suprimento_gas_name}.azurewebsites.net"
  ]

  func_app_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string

    APP_BUSINESS = var.business

    MONGO_URL =  module.cosmosdb.connection_str
    DB_NAME = var.db_name_adiciona_contrato
    DB_NAME_CONTRATO = var.db_name_adiciona_contrato_cliente
    DB_NAME_USUARIO = var.db_name_adiciona_contrato_usuario
    DB_NAME_INVENTARIO = var.db_name_inventario
    DB_NAME_FATURAMENTO = var.db_name_faturamento
    DB_NAME_HISTORICO = var.db_name_adiciona_contrato_historico
    DB_NAME_PROTOCOLO = var.db_name_adiciona_contrato_protocolo

    FT_SMALL_SCALE = var.ft_small_scale
    FT_APURACAO_MULTI = var.ft_apuracao_multi

    USUARIO_SISTEMA = var.usuario_sistema

    AZURE_CONNECTION_STRING = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY = module.storage-account.primary_access_key

    APROVA_PROG_AUTO = var.aprova_programacao_automaticamente

    TERMINAL_NOME=var.func_adiciona_contrato_terminal_nome

    WEBSITE_TIME_ZONE = "Etc/UTC"
  
  }

  depends_on = [module.cosmosdb]
}


#--------------
# Function app Envio Email Fila
#--------------
module "function_envio_email_fila" {
  source = "./modules/function-app"
  #app_service_id = local.function_envio_email_fila_app_id
  app_name = "envio-email"
  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_envio_email

  function_app_name = var.func_envio_email_name

  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags
  
  site_config_cors = [
    "https://${module.function_usuario_auth.function_app_name}.azurewebsites.net",
    "https://${var.app_cliente_name}.azurewebsites.net",
  ]

  func_app_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string
    
    APP_BUSINESS = var.business

    DB_CONNECTION_STRING =  module.cosmosdb.connection_str
    DB_NAME = var.db_name_envio_email
    DB_NAME_NOTIFICACAO = var.db_name_notificacao_envio_email

    EMAIL_PORT = var.send_grid_port,
    EMAIL_HOST = var.send_grid_host,
    EMAIL_USERNAME = var.send_grid_username,
    EMAIL_KEY = var.send_grid_key,
    EMAIL_FROM = var.send_grid_from_email,

    EMAIL_REDEFINICAO_SENHA_URL = var.url_redefinicao_senha_envio_email,
    EMAIL_LOGO_URL = var.cdn_logo_envio_email

    PORTAL_URL = var.portal_url,
    BACKOFFICE_URL = var.backoffice_url,

    AZURE_CONNECTION_STRING = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY = module.storage-account.primary_access_key

    WEBSITE_TIME_ZONE = "Etc/UTC"

  }

  depends_on = [module.cosmosdb]
}


#--------------
# Function app Historico Dados Fila
#--------------
module "function_historico_dados_fila" {
  source = "./modules/function-app"
  #app_service_id = local.function_historico_dados_fila_app_id
  app_name = "historico-dados-fila"
  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_historico_dados_fila

  function_app_name = var.func_historico_dados_fila_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags


  site_config_cors = [
    "https://${var.app_cliente_name}.azurewebsites.net",
    "https://${var.app_backoffice_name}.azurewebsites.net",
    "https://${var.func_adiciona_contrato_name}.azurewebsites.net",
    "https://${var.func_protocolo_fila_name}.azurewebsites.net"
  ]

  func_app_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string

    APP_BUSINESS = var.business

    DB_NAME = var.db_name_historico_dados
    DB_CONNECTION_STRING = module.cosmosdb.connection_str

    AZURE_CONNECTION_STRING = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY = module.storage-account.primary_access_key
    AZURE_TENANT_ID = var.azure_tenant_id_non_prod

    WEBSITE_TIME_ZONE = "Etc/UTC"
   
  }
}


#--------------
# Function app protocolo-fila
#--------------
module "function_protocolo_fila" {
  source = "./modules/function-app"
  #app_service_id = local.function_protocolo_fila_app_id
  app_name = "fila-protocolo"
  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_fila_protocolo

  function_app_name = var.func_protocolo_fila_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags

  site_config_cors = [
    "https://${var.app_cliente_name}.azurewebsites.net",
    "https://${var.app_backoffice_name}.azurewebsites.net",
    "https://${var.func_adiciona_contrato_name}.azurewebsites.net",
    "https://${var.func_historico_dados_fila_name}.azurewebsites.net"
  ]

  func_app_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string

    APP_BUSINESS = var.business

    DB_NAME = var.db_name_protocolo_fila
    DB_CONNECTION_STRING = module.cosmosdb.connection_str

    AZURE_CONNECTION_STRING = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY = module.storage-account.primary_access_key
    AZURE_TENANT_ID = var.azure_tenant_id_non_prod

    WEBSITE_TIME_ZONE = "Etc/UTC"
    
  }
  
}


#--------------
# Function app inventario
#--------------

locals {
    inventario_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string
    APP_BUSINESS = var.business
    DB_NAME = var.db_name_inventario
    DB_NAME_PROGRAMACAO = var.db_name_consumo_gas
    DB_NAME_RELATORIO=var.db_name_relatorio_inventario
    DB_NAME_CLIENTE=var.db_name_cliente_inventario
    STRING_CONNECTION = module.cosmosdb.connection_str
    AZURE_CONNECTION_STRING = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY = module.storage-account.primary_access_key
    AZURE_TENANT_ID = var.azure_tenant_id_non_prod
    JWT_SECRET = var.jwt_secret
    WEBSITE_TIME_ZONE = "Etc/UTC"
    FEATURE_TOGGLE_API_URL = var.api_feature_toggle_url_inventario
    
  }
}

module "function_inventario_fila" {
  count = var.business == "trsp" ? 1 : var.business == "trqa" ? 1 : 0
  source = "./modules/function-app"

  app_name = "inventario"
  #app_service_id = local.function_inventario_fila_app_id

  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_inventario
  

  function_app_name = var.func_inventario_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags

  site_config_cors = [
    "https://${var.app_cliente_name}.azurewebsites.net",
    "https://${var.app_backoffice_name}.azurewebsites.net",
  ]

func_app_settings = local.inventario_settings

}

#--------------
# Function app config programação automatica
#--------------

locals {
  program_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string
    APP_BUSINESS = var.business
    DB_NAME = var.db_name_prog_automatica_consumo_gas
    DB_NAME_USUARIO = var.db_name_prog_automatica_usuario
    DB_NAME_CONFIG_PROGRAMACAO = var.db_name_prog_automatica_config
    MONGO_URL = module.cosmosdb.connection_str
    API_PROGRAMACAO = var.func_config_prog_api_programacao
    API_AUTH_PWT = var.func_config_prog_api_auth_pwt
    PWT_INTEGRACAO = var.func_config_prog_pwt_integracao
    GATEWAY_TOKEN = var.func_config_prog_gateway_token
    API_INVENTARIO=var.func_config_prog_api_inventario
    CNPJ_INVENTARIO=var.func_config_prog_cnpj_inventario
    TERMINAL_NOME=var.func_config_prog_terminal_nome
    AZURE_CONNECTION_STRING = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY = module.storage-account.primary_access_key
    AZURE_TENANT_ID = var.azure_tenant_id_non_prod
    JWT_SECRET = var.jwt_secret
    WEBSITE_TIME_ZONE = "Etc/UTC"

  }
}

module "function_prog_automatica_fila" {
  count = var.business == "cmer" ? 1 : var.business == "cmqa" ? 1 : 0
  source = "./modules/function-app"
  # app_service_id = local.function_prog_automatica_fila_app_id
  app_name = "prog-automatica"
  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_prog_automatica

  function_app_name = var.func_prog_automatica_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags

  site_config_cors = [
    "https://${var.app_cliente_name}.azurewebsites.net",
    "https://${var.app_backoffice_name}.azurewebsites.net",
    "https://${module.function_cliente_contrato.function_app_name}.azurewebsites.net",
    "https://${module.function_consumo_gas.function_app_name}.azurewebsites.net",
  ]

  func_app_settings = local.program_settings
  
}

#--------------
# Function app faturamento
#--------------

locals {
  faturamento_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY            = module.app-insights.appi_key
    APPLICATIONINSIGHTS_CONNECTION_STRING     = module.app-insights.appi_connection_string
    APPINSIGHTS_STRING                         = module.app-insights.appi_connection_string
    APP_BUSINESS                               = var.business
    DB_NAME             = var.db_name_faturamento
    DB_NAME_USUARIO     = var.db_name_usuario_faturamento
    DB_NAME_HISTORICO   = var.db_name_historico_faturamento
    DB_NAME_PROTOCOLO   = var.db_name_protocolo_faturamento
    DB_NAME_COMENTARIO  = var.db_name_comentario_faturamento
    DB_NAME_PROGRAMACAO = var.db_name_consumo_gas_faturamento
    DB_NAME_CLIENTE     = var.db_name_cliente_faturamento
    API_INVENTARIO_QDR_URL = var.func_faturamento_api_inventario_qdr_url
    TERMINAL_NOME           = var.func_faturamento_terminal_nome
    BLOB_STORAGE_ACCOUNT_NAME   = var.stg_name_faturamento
    BLOB_STORAGE_CONTAINER_NAME = var.stg_container_name_faturamento
    BLOB_STORAGE_ACCOUNT_KEY    = module.storage-account.primary_access_key
    STRING_CONNECTION           = module.cosmosdb.connection_str
    GATEWAY_TOKEN               = var.func_config_prog_gateway_token
    AZURE_CONNECTION_STRING     = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY            = module.storage-account.primary_access_key
    AZURE_TENANT_ID             = tostring(var.azure_tenant_id_non_prod)
    JWT_SECRET                  = var.jwt_secret
    WEBSITE_TIME_ZONE           = "Etc/UTC"
    FEATURE_TOGGLE_API_URL      = var.api_feature_toggle_url_faturamento
  }
}

module "function_faturamento" {
  count = var.business == "cmer" ? 1 : var.business == "cmqa" ? 1 : 0
  source = "./modules/function-app"
  #app_service_id  = local.function_faturamento_app_id
  app_name = "faturamento"
  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_faturamento       

  function_app_name = var.func_faturamento_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags

  site_config_cors = [
    "https://${var.app_cliente_name}.azurewebsites.net",
    "https://${var.app_backoffice_name}.azurewebsites.net",
  ]

  func_app_settings = local.faturamento_settings

}

#--------------
# Function app Feature Toggle
#--------------
module "function_feature_toggle" {
  source = "./modules/function-app"
  app_name = "feature-toggle"
  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
  ip_static = var.ip_static
  ip_private = var.ip_feature_toggle
  app_service_id = var.app_service_id

  function_app_name = var.func_feature_toggle_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id = azurerm_resource_group.rg.id
  fn_storage_account_name = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id = azurerm_service_plan.asp_func_001.id
  tags = var.tags

   site_config_cors = [
    "https://${var.app_cliente_name}.azurewebsites.net",
    "https://${var.app_backoffice_name}.azurewebsites.net",
    "https://${var.func_suprimento_gas_name}.azurewebsites.net",
    "https://${var.func_supridor_contrato_name}.azurewebsites.net",
    "https://${var.func_cliente_contrato_name}.azurewebsites.net",
    "https://${var.func_inventario_name}.azurewebsites.net",
    "https://${var.func_consumo_gas_name}.azurewebsites.net",
    "https://${var.func_usuario_auth_name}.azurewebsites.net",
  ]

  func_app_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string

    APP_BUSINESS = var.business
    
    STRING_CONNECTION = module.cosmosdb.connection_str
    DB_NAME = var.db_name_feature_toggle

    AZURE_CONNECTION_STRING = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY = module.storage-account.primary_access_key
    AZURE_TENANT_ID = var.azure_tenant_id_non_prod

    JWT_SECRET = var.jwt_secret

    WEBSITE_TIME_ZONE = "Etc/UTC"
    
  }
  
  depends_on = [module.cosmosdb]
}


#--------------
# Database Feature Toggle
#--------------
resource "azurerm_cosmosdb_mongo_database" "database_feature_toggle" {
  name = var.db_name_feature_toggle
  resource_group_name = var.shared_rg
  account_name        = module.cosmosdb.cosmosdb_account_name
}


#--------------
# Function Proxy API PIMS
#--------------
module "function_piwebapi_proxy" {
  count  = var.business == "trsp" ? 1 : 0 
  source = "./modules/function-app"

  app_name = "piwebapi_proxy"
  app_service_id = var.app_service_id
  business = var.business
  env = var.env
  subnet_id = data.azurerm_subnet.snet_portal_prog.id
  subnet_id_integration = data.azurerm_subnet.snet_portal_prog.id
  private_dns_zone = data.azurerm_private_dns_zone.private_dns_zone_con.id

  ip_static  = var.business == "trsp" ? var.ip_static : false
  ip_private = var.ip_piwebapi_proxy

  function_app_name                 = var.func_piwebapi_proxy
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  rg-id                             = azurerm_resource_group.rg.id
  fn_storage_account_name          = module.storage-account.name
  fn_storage_account_primary_access_key = module.storage-account.primary_access_key
  fn_app_service_plan_id           = azurerm_service_plan.asp_func_001.id
  tags                              = var.tags

  site_config_cors = [""]

  func_app_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING             = module.app-insights.appi_connection_string
    AZURE_CONNECTION_STRING        = module.storage-account.primary_connection_string
    AZURE_ACCESS_KEY               = module.storage-account.primary_access_key
  }
}
#--------------
# Web App Cliente Comercializadora
#--------------
module "webapp_cliente" {
  source = "./modules/webapp"

  webapp_name = var.app_cliente_name
  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  app_service_plan_id = azurerm_service_plan.asp_webapp.id
  tags = var.tags
  log_analytics_id = module.log_analytics.workspace_id

  site_config_cors = [""]
  # site_config_cors=[
  #   "https://${module.function_cliente_contrato.function_app_name}.azurewebsites.net",
  #   "https://${module.function_usuario_auth.function_app_name}.azurewebsites.net",
  #   "https://${module.function_consumo_gas.function_app_name}.azurewebsites.net",
  #   "https://${module.function_supridor_contrato.function_app_name}.azurewebsites.net",
  #   "https://${module.function_suprimento_gas.function_app_name}.azurewebsites.net",
  #   "https://${module.function_protocolo_relatorio.function_app_name}.azurewebsites.net",
  #   "https://${module.function_notificacao.function_app_name}.azurewebsites.net"
  # ]

  webapp_app_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string

    #MS_CLIENTE_URL = "https://${module.function_cliente_contrato.function_app_name}.azurewebsites.net/api"
    #MS_USUARIO_URL = "https://${module.function_usuario_auth.function_app_name}.azurewebsites.net/api"
    #MS_PROGRAMACAO_URL = "https://${module.function_consumo_gas.function_app_name}.azurewebsites.net/api"
    #MS_SUPRIDOR_URL = "https://${module.function_supridor_contrato.function_app_name}.azurewebsites.net/api"
    #MS_SUPRIMENTO_URL = "https://${module.function_suprimento_gas.function_app_name}.azurewebsites.net/api"
    #MS_PROTOCOLO_URL = "https://${module.function_protocolo_relatorio.function_app_name}.azurewebsites.net/api"
    #MS_NOTIFICACAO_URL = "https://${module.function_notificacao.function_app_name}.azurewebsites.net/api"

    THEME_NAME = var.theme_name_cliente_comercializadora
    THEME_URL_LOGO = var.url_logo_cliente_comercializadora
    THEME_FAVICON = var.theme_favicon_portal
    THEME_TITLE_KEY = var.theme_title_key

    WEBSITE_TIME_ZONE = "Etc/UTC"
  }

}

# Private link / endpoint Cliente
# module "pep_webapp_cliente" {
#   source = "./modules/private-endpoint"
#   rg-name = azurerm_resource_group.rg.name
#   location            = azurerm_resource_group.rg.location
#   pep-name = "ed-${var.env}-pep-webapp-${var.business}-cliente"
#   subnet-id = data.azurerm_subnet.snet_portal_prog.id
#   psc-name = "ed-${var.env}-psc-webapp-${var.business}-cliente"
#   nic-name = "ed-${var.env}-nic-webapp-${var.business}-cliente"
#   resource-id = module.webapp_cliente.webapp_id
#   private-dns-zone = data.azurerm_private_dns_zone.private_dns_zone_con.id
#   function = module.webapp_cliente
#   ip-static = var.ip_static
#   ip-private = var.ip_webapp_cliente
#   ip-name = "ed-${var.env}-ip-webapp-${var.business}-cliente"
#   tags = var.tags
# }

# Private link / endpoint Cliente
module "pep_webapp_cliente" {

source              = "./modules/private-endpoint"
rg-name             = azurerm_resource_group.rg.name
location            = azurerm_resource_group.rg.location
pep-name            = "$ed-${var.env}-pep-webapp-${var.business}-cliente"
psc-name            = "$ed-${var.env}-psc-webapp-${var.business}-cliente"
nic-name            = "$ed-${var.env}-nic-webapp-${var.business}-cliente"
ip-name             = "$ed-${var.env}-ip-webapp-${var.business}-cliente"
subnet-id           = data.azurerm_subnet.snet_portal_prog.id
private-dns-zone    = data.azurerm_private_dns_zone.private_dns_zone_con.id
resource-id         = module.webapp_cliente.webapp_id
ip-static           = var.ip_static
ip-private          = var.ip_webapp_cliente
function           = false
tags                = var.tags
}

module "function_firewall_webapp_cliente" {
  source = "./modules/webapp-rule-firewall"
  function_app_name = var.app_cliente_name
  env = var.env
  rg-name  = azurerm_resource_group.rg.name
  function_pep = module.pep_webapp_cliente
  function = module.webapp_cliente
}

#--------------
# Web App Backoffice Comercializadora
#--------------
module "webapp_backoffice" {
  source = "./modules/webapp"

  webapp_name = var.app_backoffice_name

  rg-name  = azurerm_resource_group.rg.name
  location = azurerm_resource_group.rg.location
  app_service_plan_id = azurerm_service_plan.asp_webapp.id
  tags = var.tags
  log_analytics_id = module.log_analytics.workspace_id

  site_config_cors = [""]
  # site_config_cors=[
  #   "https://${module.function_cliente_contrato.function_app_name}.azurewebsites.net",
  #   "https://${module.function_usuario_auth.function_app_name}.azurewebsites.net",
  #   "https://${module.function_consumo_gas.function_app_name}.azurewebsites.net",
  #   "https://${module.function_supridor_contrato.function_app_name}.azurewebsites.net",
  #   "https://${module.function_suprimento_gas.function_app_name}.azurewebsites.net",
  #   "https://${module.function_protocolo_relatorio.function_app_name}.azurewebsites.net",
  #   "https://${module.function_notificacao.function_app_name}.azurewebsites.net"
  # ]

  webapp_app_settings = {
    APPINSIGHTS_INSTRUMENTATIONKEY = module.app-insights.appi_key
    APPINSIGHTS_STRING = module.app-insights.appi_connection_string

    #MS_CLIENTE_URL = "https://${module.function_cliente_contrato.function_app_name}.azurewebsites.net/api"
    #MS_USUARIO_URL = "https://${module.function_usuario_auth.function_app_name}.azurewebsites.net/api"
    #MS_PROGRAMACAO_URL = "https://${module.function_consumo_gas.function_app_name}.azurewebsites.net/api"
    #MS_SUPRIDOR_URL = "https://${module.function_supridor_contrato.function_app_name}.azurewebsites.net/api"
    #MS_SUPRIMENTO_URL = "https://${module.function_suprimento_gas.function_app_name}.azurewebsites.net/api"
    #MS_PROTOCOLO_URL = "https://${module.function_protocolo_relatorio.function_app_name}.azurewebsites.net/api"
    #MS_NOTIFICACAO_URL = "https://${module.function_notificacao.function_app_name}.azurewebsites.net/api"

    THEME_NAME = var.theme_name_backoffice_comercializadora
    THEME_URL_LOGO = var.url_logo_backoffice_comercializadora
    THEME_FAVICON = var.theme_favicon_backoffice
    MAX_VAZAO_DIARIA = var.limite_regaseificacao_terminal

    WEBSITE_TIME_ZONE = "Etc/UTC"
    
  }
}

# Private link / endpoint Backoffice
module "pep_webapp_backoffice" {

source              = "./modules/private-endpoint"
rg-name             = azurerm_resource_group.rg.name
location            = azurerm_resource_group.rg.location
pep-name            = "$ed-${var.env}-pep-webapp-${var.business}-cliente"
psc-name            = "$ed-${var.env}-psc-webapp-${var.business}-cliente"
nic-name            = "$ed-${var.env}-nic-webapp-${var.business}-cliente"
ip-name             = "$ed-${var.env}-ip-webapp-${var.business}-cliente"
subnet-id           = data.azurerm_subnet.snet_portal_prog.id
private-dns-zone    = data.azurerm_private_dns_zone.private_dns_zone_con.id
resource-id         = module.webapp_cliente.webapp_id
ip-static           = var.ip_static
ip-private          = var.ip_webapp_cliente
function           = false
tags                = var.tags
}

module "function_firewall_webapp_backoffice" {
  source = "./modules/webapp-rule-firewall"
  function_app_name = var.app_backoffice_name
  rg-name  = azurerm_resource_group.rg.name
  env = var.env
  function_pep = module.pep_webapp_backoffice
  function = module.webapp_backoffice
}

