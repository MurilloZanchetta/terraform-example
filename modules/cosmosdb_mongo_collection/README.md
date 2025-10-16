<!-- BEGIN_AUTOMATED_TF_DOCS_BLOCK -->
## Requirements

No requirements.
```hcl
module "example" {
	 source  = "<module-path>"

	 # Required variables
	 collection_name  = 
	 cosmosdb_account_name  = 
	 database_name  = 
	 rg-name  = 
}
```
## Resources

| Name | Type |
|------|------|
| [azurerm_cosmosdb_mongo_collection.collection](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/cosmosdb_mongo_collection) | resource |
## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_collection_name"></a> [collection\_name](#input\_collection\_name) | Nome da Collection Mongo | `any` | n/a | yes |
| <a name="input_cosmosdb_account_name"></a> [cosmosdb\_account\_name](#input\_cosmosdb\_account\_name) | Nome do CosmosDB | `any` | n/a | yes |
| <a name="input_database_name"></a> [database\_name](#input\_database\_name) | Nome do db mongo | `any` | n/a | yes |
| <a name="input_rg-name"></a> [rg-name](#input\_rg-name) | Nome do resource group | `any` | n/a | yes |
## Outputs

No outputs.
<!-- END_AUTOMATED_TF_DOCS_BLOCK -->