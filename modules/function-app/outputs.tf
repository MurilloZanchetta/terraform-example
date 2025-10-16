output "function_app_name" {
  value = azurerm_linux_function_app.func-app.name
  description = "Nome da Function"
}

output "pep_function" {
  value = module.pep_function
  description = "Objeto do Private Endpoint da Function"
}

# output "function_app_id" {
#   description = "ID da Function App criada"
#   value       = module.function_nome.function_app_id

# }

# output "function_cliente_contrato_app_id" {
#   value = module.function_cliente_contrato.function_app_id
# }

# output "function_usuario_auth_app_id" {
#   value = module.function_usuario_auth.function_app_id
# }

# output "function_consumo_gas_app_id" {
#   value = module.function_consumo_gas.function_app_id
# }

# output "function_supridor_contrato_app_id" {
#   value = module.function_supridor_contrato[0].function_app_id
# }

# output "function_suprimento_gas_app_id" {
#   value = module.function_suprimento_gas[0].function_app_id
# }

# output "function_protocolo_relatorio_app_id" {
#   value = module.function_protocolo_relatorio.function_app_id
# }

# output "function_notificacao_app_id" {
#   value = module.function_notificacao.function_app_id
# }

# output "function_comentario_app_id" {
#   value = module.function_comentario.function_app_id
# }

# output "function_transporte_app_id" {
#   value = module.function_transporte[0].function_app_id
# }

# output "function_adiciona_contrato_fila_app_id" {
#   value = module.function_adiciona_contrato_fila.function_app_id
# }

# output "function_envio_email_fila_app_id" {
#   value = module.function_envio_email_fila.function_app_id
# }

# output "function_historico_dados_fila_app_id" {
#   value = module.function_historico_dados_fila.function_app_id
# }

# output "function_protocolo_fila_app_id" {
#   value = module.function_protocolo_fila.function_app_id
# }

# output "function_inventario_fila_app_id" {
#   value = module.function_inventario_fila[0].function_app_id
# }

# output "function_prog_automatica_fila_app_id" {
#   value = module.function_prog_automatica_fila[0].function_app_id
# }

# output "function_faturamento_app_id" {
#   value = module.function_faturamento[0].function_app_id
# }

