variable "location" {
  description = "The Azure Region in which all resources groups should be created."
}

variable "rg-name" {
  description = "The name of the resource group"
}


variable "storage_account_name"{
  description = "The storage name for CDN"
}


variable "cdn_profile_name"{

}


variable "storage_container_name"{

}

variable "cdn_endpoint_name"{
  
}

variable "tags" {
  type = map 
}

variable "env" {
  
}

variable "business" {
 
}

variable "private-dns-zone" {
  type = string
}

variable "subnet-id"{

}