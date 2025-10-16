# variable "name_key_vault" {
#     type = string
# }

variable "location" {
    type = string
}

variable "rg-name" {
    type = string
}

variable "tenant_id" {
    type = string
}

variable "object_id" {
    type= string
  
}

variable "env" {
  description = "Ambiente de Deploy"
}

variable "business" {
  type= string
  description = "Negocio que o app pertence"
}

variable "subnet_id" {
  description = "Subnet da Inbound da Function"
}


variable "private_dns_zone" {
  description = "Private DNS Zone do PEP da Function"
}

variable "tags" {
  type = map 
}

variable "key_vault_name" {
  description = "Prefixo do nome do Key Vault"
  type        = string
}
