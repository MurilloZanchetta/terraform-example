output "cosmosdb_account_id" {
  value = azurerm_cosmosdb_account.cosmosdb.id
  description = "ID da cosmosdb account"
}

output "cosmosdb_account_name" {
  value = azurerm_cosmosdb_account.cosmosdb.name
  description = "Nome da cosmosdb account"
}

output "cosmosdb_account_endpoint" {
  value = azurerm_cosmosdb_account.cosmosdb.endpoint
  description = "endpoint cosmosdb account"
}

output "connection_str" {
   value = "AccountEndpoint=${data.azurerm_cosmosdb_account.cosmosdb.endpoint};AccountKey=${data.azurerm_cosmosdb_account.cosmosdb.primary_key};"
}