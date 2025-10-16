<!-- BEGIN_AUTOMATED_TF_DOCS_BLOCK -->
## Requirements

No requirements.
```hcl
module "example" {
	 source  = "<module-path>"

	 # Required variables
	 function  = 
	 location  = 
	 pep-name  = 
	 private-dns-zone  = 
	 psc-name  = 
	 resource-id  = 
	 rg-name  = 
	 subnet-id  = 

	 # Optional variables
	 ip-name  = "null"
	 ip-private  = "null"
	 ip-static  = false
	 subresource_names  = "sites"
}
```
## Resources

| Name | Type |
|------|------|
| [azurerm_private_endpoint.pep](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/private_endpoint) | resource |
| [azurerm_private_endpoint.pep_static](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/private_endpoint) | resource |
## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_function"></a> [function](#input\_function) | The name of the function private endpoint | `any` | n/a | yes |
| <a name="input_ip-name"></a> [ip-name](#input\_ip-name) | n/a | `string` | `"null"` | no |
| <a name="input_ip-private"></a> [ip-private](#input\_ip-private) | IP privado do Recurso | `string` | `"null"` | no |
| <a name="input_ip-static"></a> [ip-static](#input\_ip-static) | Ativa o IP estatico | `bool` | `false` | no |
| <a name="input_location"></a> [location](#input\_location) | The Azure Region in which all resources groups should be created. | `any` | n/a | yes |
| <a name="input_pep-name"></a> [pep-name](#input\_pep-name) | n/a | `any` | n/a | yes |
| <a name="input_private-dns-zone"></a> [private-dns-zone](#input\_private-dns-zone) | n/a | `string` | n/a | yes |
| <a name="input_psc-name"></a> [psc-name](#input\_psc-name) | n/a | `any` | n/a | yes |
| <a name="input_resource-id"></a> [resource-id](#input\_resource-id) | n/a | `any` | n/a | yes |
| <a name="input_rg-name"></a> [rg-name](#input\_rg-name) | The name of the resource group | `any` | n/a | yes |
| <a name="input_subnet-id"></a> [subnet-id](#input\_subnet-id) | n/a | `any` | n/a | yes |
| <a name="input_subresource_names"></a> [subresource\_names](#input\_subresource\_names) | n/a | `string` | `"sites"` | no |
## Outputs

No outputs.
<!-- END_AUTOMATED_TF_DOCS_BLOCK -->