<!-- BEGIN_AUTOMATED_TF_DOCS_BLOCK -->
## Requirements

No requirements.
```hcl
module "example" {
	 source  = "<module-path>"

	 # Required variables
	 business  = 
	 cdn_endpoint_name  = 
	 cdn_profile_name  = 
	 env  = 
	 location  = 
	 private-dns-zone  = 
	 rg-name  = 
	 storage_account_name  = 
	 storage_container_name  = 
	 subnet-id  = 
	 tags  = 
}
```
## Resources

| Name | Type |
|------|------|
| [azurerm_cdn_endpoint.cdn](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/cdn_endpoint) | resource |
| [azurerm_cdn_profile.cdn](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/cdn_profile) | resource |
| [azurerm_storage_account.cdn](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/storage_account) | resource |
| [azurerm_storage_container.cdn](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/storage_container) | resource |
## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_business"></a> [business](#input\_business) | n/a | `any` | n/a | yes |
| <a name="input_cdn_endpoint_name"></a> [cdn\_endpoint\_name](#input\_cdn\_endpoint\_name) | n/a | `any` | n/a | yes |
| <a name="input_cdn_profile_name"></a> [cdn\_profile\_name](#input\_cdn\_profile\_name) | n/a | `any` | n/a | yes |
| <a name="input_env"></a> [env](#input\_env) | n/a | `any` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | The Azure Region in which all resources groups should be created. | `any` | n/a | yes |
| <a name="input_private-dns-zone"></a> [private-dns-zone](#input\_private-dns-zone) | n/a | `string` | n/a | yes |
| <a name="input_rg-name"></a> [rg-name](#input\_rg-name) | The name of the resource group | `any` | n/a | yes |
| <a name="input_storage_account_name"></a> [storage\_account\_name](#input\_storage\_account\_name) | The storage name for CDN | `any` | n/a | yes |
| <a name="input_storage_container_name"></a> [storage\_container\_name](#input\_storage\_container\_name) | n/a | `any` | n/a | yes |
| <a name="input_subnet-id"></a> [subnet-id](#input\_subnet-id) | n/a | `any` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | n/a | `map` | n/a | yes |
## Outputs

| Name | Description |
|------|-------------|
| <a name="output_storage_cdn_id"></a> [storage\_cdn\_id](#output\_storage\_cdn\_id) | ID |
<!-- END_AUTOMATED_TF_DOCS_BLOCK -->