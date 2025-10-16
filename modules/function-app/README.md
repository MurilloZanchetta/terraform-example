<!-- BEGIN_AUTOMATED_TF_DOCS_BLOCK -->
## Requirements

No requirements.
```hcl
module "example" {
	 source  = "<module-path>"

	 # Required variables
	 app_name  = 
	 business  = 
	 env  = 
	 fn_app_service_plan_id  = 
	 fn_storage_account_name  = 
	 fn_storage_account_primary_access_key  = 
	 func_app_settings  = 
	 function_app_name  = 
	 location  = 
	 private_dns_zone  = 
	 rg-id  = 
	 rg-name  = 
	 site_config_cors  = 
	 subnet_id  = 
	 subnet_id_integration  = 
	 tags  = 

	 # Optional variables
	 ip_private  = "null"
	 ip_static  = false
}
```
## Resources

| Name | Type |
|------|------|
| [azurerm_app_service_virtual_network_swift_connection.vnet-integration](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/app_service_virtual_network_swift_connection) | resource |
| [azurerm_linux_function_app.func-app](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/linux_function_app) | resource |
## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_app_name"></a> [app\_name](#input\_app\_name) | Nome do App | `any` | n/a | yes |
| <a name="input_business"></a> [business](#input\_business) | Negocio que o app pertence | `any` | n/a | yes |
| <a name="input_env"></a> [env](#input\_env) | Ambiente de Deploy | `any` | n/a | yes |
| <a name="input_fn_app_service_plan_id"></a> [fn\_app\_service\_plan\_id](#input\_fn\_app\_service\_plan\_id) | n/a | `any` | n/a | yes |
| <a name="input_fn_storage_account_name"></a> [fn\_storage\_account\_name](#input\_fn\_storage\_account\_name) | Nome do Storage | `any` | n/a | yes |
| <a name="input_fn_storage_account_primary_access_key"></a> [fn\_storage\_account\_primary\_access\_key](#input\_fn\_storage\_account\_primary\_access\_key) | Storage Key | `any` | n/a | yes |
| <a name="input_func_app_settings"></a> [func\_app\_settings](#input\_func\_app\_settings) | n/a | `map` | n/a | yes |
| <a name="input_function_app_name"></a> [function\_app\_name](#input\_function\_app\_name) | The name of the function app | `any` | n/a | yes |
| <a name="input_ip_private"></a> [ip\_private](#input\_ip\_private) | IP privado do Recurso | `string` | `"null"` | no |
| <a name="input_ip_static"></a> [ip\_static](#input\_ip\_static) | Ativa o IP estatico | `bool` | `false` | no |
| <a name="input_location"></a> [location](#input\_location) | The Azure Region in which all resources groups should be created. | `any` | n/a | yes |
| <a name="input_private_dns_zone"></a> [private\_dns\_zone](#input\_private\_dns\_zone) | Private DNS Zone do PEP da Function | `any` | n/a | yes |
| <a name="input_rg-id"></a> [rg-id](#input\_rg-id) | The id of the resource group | `any` | n/a | yes |
| <a name="input_rg-name"></a> [rg-name](#input\_rg-name) | The name of the resource group | `any` | n/a | yes |
| <a name="input_site_config_cors"></a> [site\_config\_cors](#input\_site\_config\_cors) | Urls das aplicação que teram comunicação | `any` | n/a | yes |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | Subnet da Inbound da Function | `any` | n/a | yes |
| <a name="input_subnet_id_integration"></a> [subnet\_id\_integration](#input\_subnet\_id\_integration) | Subnet da Outbound da Function | `any` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | n/a | `map` | n/a | yes |
## Outputs

| Name | Description |
|------|-------------|
| <a name="output_function_app_id"></a> [function\_app\_id](#output\_function\_app\_id) | ID da Function |
| <a name="output_function_app_name"></a> [function\_app\_name](#output\_function\_app\_name) | Nome da Function |
| <a name="output_pep_function"></a> [pep\_function](#output\_pep\_function) | Objeto do Private Endpoint da Function |
<!-- END_AUTOMATED_TF_DOCS_BLOCK -->