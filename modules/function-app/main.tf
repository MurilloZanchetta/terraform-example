#--------------
# Function app
#--------------

# resource "azurerm_linux_function_app" "func-app" {
#   name                = var.function_app_name
#   resource_group_name = var.rg-name
#   location            = var.location

#   storage_account_name = var.fn_storage_account_name
#   storage_account_access_key = var.fn_storage_account_primary_access_key
#   service_plan_id      = var.fn_app_service_plan_id
#   functions_extension_version = "~4"
#   https_only = true
  
  
#   tags = var.tags
  
#   site_config {
#     always_on = true
#     http2_enabled = true
    
#     application_stack {
#       node_version = "16"
#     }
#     cors {
#       allowed_origins = tolist(var.site_config_cors)
#     }
#   }
#   app_settings = var.func_app_settings

#   lifecycle { 
#     ignore_changes = [virtual_network_subnet_id] 
#     }
# }

#Private link / endpoint Cliente Contrato
module "pep_function" {
  source = "../private-endpoint"
  rg-name = var.rg-name
  location = var.location
  pep-name = "ed-${var.env}-pep-func-${var.business}-${var.app_name}"
  subnet-id = var.subnet_id
  psc-name = "ed-${var.env}-psc-func-${var.business}-${var.app_name}"
  nic-name = "ed-${var.env}-nic-func-${var.business}-${var.app_name}"
  resource-id = azurerm_linux_function_app.func-app.id
  private-dns-zone = var.private_dns_zone
  function = azurerm_linux_function_app.func-app
  ip-static = var.ip_static
  ip-private = var.ip_private
  ip-name = "ed-${var.env}-ip-func-${var.business}-${var.app_name}"
  tags = var.tags
}

resource "azurerm_linux_function_app" "func-app" {
  name                = var.function_app_name
  resource_group_name = var.rg-name
  location            = var.location
  service_plan_id     = var.fn_app_service_plan_id
  storage_account_name = var.fn_storage_account_name
  storage_account_access_key = var.fn_storage_account_primary_access_key
  tags = var.tags

  site_config {
    cors {
      allowed_origins = var.site_config_cors
    }
    application_stack {
      node_version = "18"
    }
  }

  app_settings = var.func_app_settings
}

# #VNET Integration 
# resource "azurerm_app_service_virtual_network_swift_connection" "vnet-integration" {
#   count = var.enable_vnet_integration ? 1 : 0
#   app_service_id = azurerm_linux_function_app.func-app.id
#   subnet_id      = var.subnet_id_integration
# }

# resource "azurerm_app_service_virtual_network_swift_connection" "vnet-integration" {
#   count = var.subnet_id_integration != null ? 1 : 0
#   app_service_id = azurerm_linux_function_app.func-app.id
#   subnet_id      = var.subnet_id_integration
# }

module "function_firewall" {
  source = "../function-app-rule-firewall"
  function_app_name = var.function_app_name
  env = var.env
  rg-name = var.rg-name
  function_pep = module.pep_function
  #function_pep = module.function_inventario.pep_function
  function = azurerm_linux_function_app.func-app
}



