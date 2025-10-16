#--------------
# Web App
#--------------
#resource "azurerm_service_plan" "asp_webapp" {
#  name                = var.asp_name
#  resource_group_name = var.rg-name
#  location            = var.location
#  os_type             = "Linux"
#  sku_name            = "B1"
#}

resource "azurerm_linux_web_app" "webapp" {
  name                = var.webapp_name
  resource_group_name = var.rg-name
  location            = var.location
  service_plan_id     = var.app_service_plan_id
  tags = var.tags
  https_only = true

  site_config {
    http2_enabled = true
    cors {
      allowed_origins = tolist(var.site_config_cors)
    }
    application_stack {
      node_version = "16-lts"
    }
    app_command_line = "pm2 serve /home/site/wwwroot --no-daemon --spa"
  }

  app_settings = var.webapp_app_settings
}