<!-- BEGIN_AUTOMATED_TF_DOCS_BLOCK -->
## Requirements

No requirements.
```hcl
module "example" {
	 source  = "<module-path>"

	 # Required variables
	 function  = 
	 function_app_name  = 
	 function_pep  = 
	 rg-name  = 
}
```
## Resources

| Name | Type |
|------|------|
| [azurerm_resource_group_template_deployment.AllowRulePublic](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/resource_group_template_deployment) | resource |
## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_function"></a> [function](#input\_function) | The name of the function private endpoint | `any` | n/a | yes |
| <a name="input_function_app_name"></a> [function\_app\_name](#input\_function\_app\_name) | The name of the function app | `any` | n/a | yes |
| <a name="input_function_pep"></a> [function\_pep](#input\_function\_pep) | The name of the function private endpoint | `any` | n/a | yes |
| <a name="input_rg-name"></a> [rg-name](#input\_rg-name) | The name of the resource group | `any` | n/a | yes |
## Outputs

No outputs.
<!-- END_AUTOMATED_TF_DOCS_BLOCK -->