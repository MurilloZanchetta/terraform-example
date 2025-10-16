output "name" {
  value = azurerm_storage_account.sa.name
  description = "Nome do stg"
}

output "primary_access_key" {
  value = azurerm_storage_account.sa.primary_access_key
  description = "access key stg"
  sensitive   = true
}

output "primary_connection_string" {
  value = azurerm_storage_account.sa.primary_connection_string
  description = "access key stg"
  sensitive   = true
}