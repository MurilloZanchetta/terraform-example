output "appi_key" {
  value = azurerm_application_insights.app-insights.instrumentation_key
  description = "key app insights"
  sensitive   = true
}

output "appi_connection_string" {
  value = azurerm_application_insights.app-insights.connection_string
  description = "Connection String app insights"
  sensitive   = true
}