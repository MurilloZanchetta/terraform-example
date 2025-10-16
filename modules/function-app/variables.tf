variable "location" {
  description = "The Azure Region in which all resources groups should be created."
}

variable "rg-name" {
  description = "The name of the resource group"
}

variable "rg-id" {
  description = "The id of the resource group"
}

#variable "fn_app_service_plan_name" {
#  description = "The name of the function app service plan"
#}

variable "function_app_name" {
  description = "The name of the function app"
}

variable "fn_storage_account_name" {
    description = "Nome do Storage"
}

variable "fn_storage_account_primary_access_key" {
    description = "Storage Key"
}

variable "site_config_cors"{
  description = "Urls das aplicação que teram comunicação "
}

variable "func_app_settings" { 
  type = map(string)
}

variable "fn_app_service_plan_id" { 
}


variable "tags" {
  type = map 
}

variable "app_name" {
  description = "Nome do App"
}

variable "env" {
  description = "Ambiente de Deploy"
}

variable "business" {
  description = "Negocio que o app pertence"
}

variable "subnet_id" {
  description = "Subnet da Inbound da Function"
}

variable "subnet_id_integration" {
  description = "Subnet da Outbound da Function"
}

variable "private_dns_zone" {
  description = "Private DNS Zone do PEP da Function"
}

variable "ip_static" {
  type = bool
  default = false
  description = "Ativa o IP estatico"
}


variable "ip_private" {
  default = "null"
  description = "IP privado do Recurso"
}

variable "enable_vnet_integration" {
  description = "Ativa a integração com VNet (Swift)"
  type        = bool
  default     = false
}

variable "app_service_id" {
  description = "ID da Function App (opcional, usado apenas para integração VNet externa)"
  type        = string
  default     = null
}
