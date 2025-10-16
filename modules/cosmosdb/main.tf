#-----------
# Cosmos db
#-----------
resource "azurerm_cosmosdb_account" "cosmosdb" {
  name                      = var.cosmosdb_name
  tags = var.tags
  offer_type                = "Standard"
  kind                      = "MongoDB"
  mongo_server_version = "4.0"
  automatic_failover_enabled = false

  resource_group_name =      var.shared_rg
  location = var.location

  consistency_policy {
    consistency_level = "Session"
  }
  capabilities {
    name = "EnableMongo"
  }
  capabilities {
    name = "EnableServerless"
  }
  capabilities {
    name = "EnableUniqueCompoundNestedDocs"
  }

  geo_location {
    location = var.location
    failover_priority = 0
  }

  
}

data "azurerm_cosmosdb_account" "cosmosdb" {
  name                = azurerm_cosmosdb_account.cosmosdb.name
  resource_group_name = var.shared_rg
}

#Private link / endpoint CosmosDb
module "pep_cosmosdb" {
  source = "../private-endpoint"
  rg-name = var.shared_rg
  location = var.location
  pep-name = "ed-${var.env}-pep-cosmosdb-portal-prog"
  subnet-id = var.subnet_id
  psc-name = "ed-${var.env}-psc-cosmosdb-portal-prog"
  nic-name = "ed-${var.env}-nic-cosmosdb-portal-prog"
  resource-id = azurerm_cosmosdb_account.cosmosdb.id
  private-dns-zone = var.private_dns_zone
  function = azurerm_cosmosdb_account.cosmosdb
  subresource_names = "MongoDB"
  tags = var.tags
}