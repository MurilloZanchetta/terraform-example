variable "pep-name" {
}

variable "psc-name" {
}

variable "nic-name" {
}

variable "subnet-id"{

}

variable "resource-id"{

}

variable "private-dns-zone"{
  type = string

}


variable "location" {
  description = "The Azure Region in which all resources groups should be created."
}

variable "rg-name" {
  description = "The name of the resource group"
}

variable "subresource_names" {
  type = string
  default = "sites"
  
}

variable "function" {
  description = "The name of the function private endpoint"
}

variable "ip-static" {
  type = bool
  default = false
  description = "Ativa o IP estatico"
}


variable "ip-private" {
  default = "null"
  description = "IP privado do Recurso"
}

variable "ip-name" {
  default = "null"
}

variable "tags" {
  type = map 
}