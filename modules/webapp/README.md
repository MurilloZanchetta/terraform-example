<!-- BEGIN_AUTOMATED_TF_DOCS_BLOCK -->
## Requirements

No requirements.
```hcl
module "example" {
	 source  = "<module-path>"

	 # Required variables
	 app_service_plan_id  = 
	 location  = 
	 rg-name  = 
	 site_config_cors  = 
	 tags  = 
	 webapp_app_settings  = 
	 webapp_name  = 
}
```
## Resources

| Name | Type |
|------|------|
| [azurerm_linux_web_app.webapp](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/linux_web_app) | resource |
## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_app_service_plan_id"></a> [app\_service\_plan\_id](#input\_app\_service\_plan\_id) | n/a | `any` | n/a | yes |
| <a name="input_location"></a> [location](#input\_location) | The Azure Region in which all resources groups should be created. | `any` | n/a | yes |
| <a name="input_rg-name"></a> [rg-name](#input\_rg-name) | The name of the resource group | `any` | n/a | yes |
| <a name="input_site_config_cors"></a> [site\_config\_cors](#input\_site\_config\_cors) | Urls das aplicação que teram comunicação | `any` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | n/a | `map` | n/a | yes |
| <a name="input_webapp_app_settings"></a> [webapp\_app\_settings](#input\_webapp\_app\_settings) | n/a | `map` | n/a | yes |
| <a name="input_webapp_name"></a> [webapp\_name](#input\_webapp\_name) | The name of the Web app | `any` | n/a | yes |
## Outputs

| Name | Description |
|------|-------------|
| <a name="output_url"></a> [url](#output\_url) | n/a |
| <a name="output_webapp_id"></a> [webapp\_id](#output\_webapp\_id) | ID da WebApp |
<!-- END_AUTOMATED_TF_DOCS_BLOCK -->