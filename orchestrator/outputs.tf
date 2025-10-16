output "webapp_backoffice_hostname" {
  description = "Hostname do portal backoffice"
  value       = module.webapp_backoffice.default_hostname
}

output "webapp_cliente_hostname" {
  description = "Hostname do portal cliente"
  value       = module.webapp_cliente.default_hostname
}