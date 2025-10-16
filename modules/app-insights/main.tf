resource "azurerm_application_insights" "app-insights" {
  name                = var.insights_name
  location            = var.location
  resource_group_name = var.rg-name
  application_type    = var.insights_type
  workspace_id = var.workspace_id
  tags = var.tags
}