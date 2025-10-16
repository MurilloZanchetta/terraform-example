variable "resource_group" {
  description = "Resource Group onde os WebApps serão criados"
  type        = string
}

variable "location" {
  description = "Localização dos recursos"
  type        = string
}

variable "app_service_plan_id" {
  description = "ID do App Service Plan"
  type        = string
}

variable "log_analytics_id" {
  description = "ID do Log Analytics Workspace"
  type        = string
}

variable "backoffice_app_settings" {
  description = "App Settings do portal backoffice"
  type        = map(string)
}

variable "cliente_app_settings" {
  description = "App Settings do portal cliente"
  type        = map(string)
}

variable "backoffice_cors" {
  description = "Configuração de CORS para o portal backoffice"
  type        = any
}

variable "cliente_cors" {
  description = "Configuração de CORS para o portal cliente"
  type        = any
}

variable "tags" {
  description = "Tags aplicadas aos recursos"
  type        = map(string)
}

variable "key_vault_name" {
  description = "Prefixo do nome do Key Vault"
  type        = string
}