variable "location" {
  description = "Região da Azure para criação do recurso"
}

variable "rg-name" {
  description = "Nome do resource group"
}

variable "name" {
  description = "Nome do Storage"
}

variable "tags" {
  type = map 
}


variable "env" {
  
}

variable "business" {
type = string 
}

variable "private-dns-zone" {
  type = string
}

variable "subnet-id"{

}

variable "private-dns-zone-queue" {
  type = string
}

variable "private-dns-zone-table" {
  type = string
}

variable "private-dns-zone-file" {
  type = string
}

