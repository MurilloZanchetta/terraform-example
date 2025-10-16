<!-- BEGIN_AUTOMATED_TF_DOCS_BLOCK -->
## Requirements

No requirements.
```hcl
module "example" {
	 source  = "<module-path>"

	 # Required variables
	 insights_name  = 
	 insights_type  = 
	 location  = 
	 rg-name  = 
	 tags  = 
}
```
## Resources

| Name | Type |
|------|------|
| [azurerm_application_insights.app-insights](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/application_insights) | resource |
## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_insights_name"></a> [insights\_name](#input\_insights\_name) | Nome do App Insights | `any` | n/a | yes |
| <a name="input_insights_type"></a> [insights\_type](#input\_insights\_type) | insights\_type | `any` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | Região da Azure para criação do recurso | `any` | n/a | yes |
| <a name="input_rg-name"></a> [rg-name](#input\_rg-name) | Nome do resource group | `any` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | n/a | `map` | n/a | yes |
## Outputs

| Name | Description |
|------|-------------|
| <a name="output_appi_connection_string"></a> [appi\_connection\_string](#output\_appi\_connection\_string) | Connection String app insights |
| <a name="output_appi_key"></a> [appi\_key](#output\_appi\_key) | key app insights |
<!-- END_AUTOMATED_TF_DOCS_BLOCK -->