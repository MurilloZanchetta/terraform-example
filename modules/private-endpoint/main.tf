# Private link  
#IP Dinamico
resource "azurerm_private_endpoint" "pep" {
  count = var.ip-static ? 0 : 1
  name                = var.pep-name
  resource_group_name = var.rg-name
  location            = var.location
  subnet_id           = var.subnet-id
  #custom_network_interface_name = var.nic-name
  #tags = var.tags
    
  private_service_connection {
    #count = var.ip-static ? 0 : 1
    name                           = var.psc-name
    is_manual_connection           = false
    private_connection_resource_id = var.resource-id
    subresource_names = [var.subresource_names]
  }


  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = [var.private-dns-zone]
    
  }

depends_on = [
  var.function
]
}

#IP Estatico
resource "azurerm_private_endpoint" "pep_static" {
  count = var.ip-static ? 1 : 0
  name                = var.pep-name
  resource_group_name = var.rg-name
  location            = var.location
  subnet_id           = var.subnet-id
  #custom_network_interface_name = var.nic-name
  #tags = var.tags

  
  private_service_connection {
    
    name                           = var.psc-name
    is_manual_connection           = false
    private_connection_resource_id = var.resource-id
    subresource_names = [var.subresource_names]
  }

  ip_configuration {

    name                          = var.ip-name
    subresource_name              = var.subresource_names
    private_ip_address            = var.ip-private

  }

  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = [var.private-dns-zone]
    
  }
  
depends_on = [
  var.function
]
}