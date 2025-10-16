<!-- BEGIN_AUTOMATED_TF_DOCS_BLOCK -->
## Requirements

No requirements.
```hcl
module "example" {
	 source  = "<module-path>"

	 # Required variables
	 business  = 
	 env  = 
	 location  = 
	 name_key_vault  = 
	 object_id  = 
	 private_dns_zone  = 
	 rg-name  = 
	 subnet_id  = 
	 tenant_id  = 
}
```
## Resources

| Name | Type |
|------|------|
| [azurerm_key_vault.kv](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/key_vault) | resource |
| [azurerm_client_config.current](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/client_config) | data source |
## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_business"></a> [business](#input\_business) | Negocio que o app pertence | `any` | n/a | yes |
| <a name="input_env"></a> [env](#input\_env) | Ambiente de Deploy | `any` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | n/a | `string` | n/a | yes |
| <a name="input_name_key_vault"></a> [name\_key\_vault](#input\_name\_key\_vault) | n/a | `string` | n/a | yes |
| <a name="input_object_id"></a> [object\_id](#input\_object\_id) | n/a | `string` | n/a | yes |
| <a name="input_private_dns_zone"></a> [private\_dns\_zone](#input\_private\_dns\_zone) | Private DNS Zone do PEP da Function | `any` | n/a | yes |
| <a name="input_rg-name"></a> [rg-name](#input\_rg-name) | n/a | `string` | n/a | yes |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | Subnet da Inbound da Function | `any` | n/a | yes |
| <a name="input_tenant_id"></a> [tenant\_id](#input\_tenant\_id) | n/a | `string` | n/a | yes |
## Outputs

| Name | Description |
|------|-------------|
| <a name="output_azurerm_key_vault_out_key_vault_id"></a> [azurerm\_key\_vault\_out\_key\_vault\_id](#output\_azurerm\_key\_vault\_out\_key\_vault\_id) | n/a |
| <a name="output_key_vault_name"></a> [key\_vault\_name](#output\_key\_vault\_name) | n/a |
| <a name="output_kv"></a> [kv](#output\_kv) | Objeto Key Vault completo |
<!-- END_AUTOMATED_TF_DOCS_BLOCK -->