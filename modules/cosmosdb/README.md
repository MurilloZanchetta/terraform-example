<!-- BEGIN_AUTOMATED_TF_DOCS_BLOCK -->
## Requirements

No requirements.
```hcl
module "example" {
	 source  = "<module-path>"

	 # Required variables
	 business  = 
	 cosmosdb_name  = 
	 env  = 
	 location  = 
	 private_dns_zone  = 
	 rg-name  = 
	 subnet_id  = 
	 tags  = 
}
```
## Resources

| Name | Type |
|------|------|
| [azurerm_cosmosdb_account.cosmosdb](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/cosmosdb_account) | resource |
## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_business"></a> [business](#input\_business) | Negocio que o app pertence | `any` | n/a | yes |
| <a name="input_cosmosdb_name"></a> [cosmosdb\_name](#input\_cosmosdb\_name) | Nome do cosmos db | `any` | n/a | yes |
| <a name="input_env"></a> [env](#input\_env) | Ambiente de Deploy | `any` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | Região da Azure para criação do recurso | `any` | n/a | yes |
| <a name="input_private_dns_zone"></a> [private\_dns\_zone](#input\_private\_dns\_zone) | Private DNS Zone do PEP | `any` | n/a | yes |
| <a name="input_rg-name"></a> [rg-name](#input\_rg-name) | Nome do resource group | `any` | n/a | yes |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | Subnet da Inbound | `any` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | n/a | `map` | n/a | yes |
## Outputs

| Name | Description |
|------|-------------|
| <a name="output_connection_str"></a> [connection\_str](#output\_connection\_str) | connection string da cosmos DB |
| <a name="output_cosmosdb_account_endpoint"></a> [cosmosdb\_account\_endpoint](#output\_cosmosdb\_account\_endpoint) | endpoint cosmosdb account |
| <a name="output_cosmosdb_account_id"></a> [cosmosdb\_account\_id](#output\_cosmosdb\_account\_id) | ID da cosmosdb account |
| <a name="output_cosmosdb_account_name"></a> [cosmosdb\_account\_name](#output\_cosmosdb\_account\_name) | Nome da cosmosdb account |
<!-- END_AUTOMATED_TF_DOCS_BLOCK -->