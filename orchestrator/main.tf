module "webapp_backoffice" {
  source = "../modules/webapp"

  webapp_name         = "portal-backoffice"
  rg-name             = var.resource_group
  location            = var.location
  app_service_plan_id = var.app_service_plan_id
  webapp_app_settings = var.backoffice_app_settings
  site_config_cors    = var.backoffice_cors
  log_analytics_id    = var.log_analytics_id
  tags                = var.tags
}

module "webapp_cliente" {
  source = "../modules/webapp"

  webapp_name         = "portal-cliente"
  rg-name             = var.resource_group
  location            = var.location
  app_service_plan_id = var.app_service_plan_id
  webapp_app_settings = var.cliente_app_settings
  site_config_cors    = var.cliente_cors
  log_analytics_id    = var.log_analytics_id
  tags                = var.tags
}
