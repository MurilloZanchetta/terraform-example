variable "location" {
  description = "Região do Azure onde os recursos serão criados"
  type        = string
}

variable "rg-name" {
  description = "Nome do Resource Group"
  type        = string
}

variable "app_service_plan_id" {
  description = "ID do App Service Plan que será usado pelo Web App"
  type        = string
}

variable "webapp_name" {
  description = "Nome único do Web App"
  type        = string
}

variable "webapp_app_settings" {
  description = "App settings do Web App"
  type        = map(string)
}

variable "site_config_cors" {
  description = "Lista de URLs permitidas no CORS"
  type        = any # opcionalmente pode ser `list(string)` se for sempre lista
}

variable "tags" {
  description = "Tags a serem aplicadas"
  type        = map(string)
}

variable "log_analytics_id" {
  description = "ID do Log Analytics Workspace para integração com o Web App"
  type        = string
}