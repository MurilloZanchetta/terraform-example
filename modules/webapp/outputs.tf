output "url" {
    value = "${azurerm_linux_web_app.webapp.name}.azurewebsites.net"
}

output "webapp_id" {
  value = azurerm_linux_web_app.webapp.id
  description = "ID da WebApp"
}

output "default_hostname" {
  description = "Hostname padrão do Web App"
  value       = azurerm_linux_web_app.webapp.default_hostname
}
