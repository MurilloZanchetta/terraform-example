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
	 name  = 
	 private-dns-zone  = 
	 private-dns-zone-file  = 
	 private-dns-zone-queue  = 
	 private-dns-zone-table  = 
	 rg-name  = 
	 subnet-id  = 
	 tags  = 
}
```
## Resources

| Name | Type |
|------|------|
| [azurerm_storage_account.sa](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/storage_account) | resource |
## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_business"></a> [business](#input\_business) | n/a | `any` | n/a | yes |
| <a name="input_env"></a> [env](#input\_env) | n/a | `any` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | Região da Azure para criação do recurso | `any` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Nome do Storage | `any` | n/a | yes |
| <a name="input_private-dns-zone"></a> [private-dns-zone](#input\_private-dns-zone) | n/a | `string` | n/a | yes |
| <a name="input_private-dns-zone-file"></a> [private-dns-zone-file](#input\_private-dns-zone-file) | n/a | `string` | n/a | yes |
| <a name="input_private-dns-zone-queue"></a> [private-dns-zone-queue](#input\_private-dns-zone-queue) | n/a | `string` | n/a | yes |
| <a name="input_private-dns-zone-table"></a> [private-dns-zone-table](#input\_private-dns-zone-table) | n/a | `string` | n/a | yes |
| <a name="input_rg-name"></a> [rg-name](#input\_rg-name) | Nome do resource group | `any` | n/a | yes |
| <a name="input_subnet-id"></a> [subnet-id](#input\_subnet-id) | n/a | `any` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | n/a | `map` | n/a | yes |
## Outputs

| Name | Description |
|------|-------------|
| <a name="output_name"></a> [name](#output\_name) | Nome do stg |
| <a name="output_primary_access_key"></a> [primary\_access\_key](#output\_primary\_access\_key) | access key stg |
| <a name="output_primary_connection_string"></a> [primary\_connection\_string](#output\_primary\_connection\_string) | access key stg |
<!-- END_AUTOMATED_TF_DOCS_BLOCK -->