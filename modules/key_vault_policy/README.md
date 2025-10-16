<!-- BEGIN_AUTOMATED_TF_DOCS_BLOCK -->
## Requirements

No requirements.
```hcl
module "example" {
	 source  = "<module-path>"

	 # Required variables
	 kv_id  = 
	 object_id  = 
	 tenant_id  = 
}
```
## Resources

| Name | Type |
|------|------|
| [azurerm_key_vault_access_policy.akv_policy](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/key_vault_access_policy) | resource |
## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_kv_id"></a> [kv\_id](#input\_kv\_id) | ID do Key Vault | `any` | n/a | yes |
| <a name="input_object_id"></a> [object\_id](#input\_object\_id) | n/a | `string` | n/a | yes |
| <a name="input_tenant_id"></a> [tenant\_id](#input\_tenant\_id) | n/a | `string` | n/a | yes |
## Outputs

No outputs.
<!-- END_AUTOMATED_TF_DOCS_BLOCK -->