variable "location" {
  description = "Região da Azure para criação do recurso"
}

variable "cosmosdb_name" {
  description = "Nome do cosmos db"
}


variable "tags" {
  type = map 
}

variable "env" {
  description = "Ambiente de Deploy"
}

# variable "business" {
#   type    = string
#   default = null
#   description = "Business para nomes. Se null, o módulo usa 'shared'."
# }

# variable "shared_rg" {
#   type = object({
#     rg_name  = string
#     location = string
#   })
# }

variable "shared_rg" {
  type = string
  default  = "ed-portal-shared-rg"
}

variable "subnet_id" {
  description = "Subnet da Inbound "
}

variable "private_dns_zone" {
  description = "Private DNS Zone do PEP"
}