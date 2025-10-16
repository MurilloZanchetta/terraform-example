data "azurerm_client_config" "current" {}

resource "random_string" "kv_suffix" {
  length  = 4
  upper   = false
  special = false
}

resource "azurerm_key_vault" "kv" {
  name                        ="${var.key_vault_name}-${random_string.kv_suffix.result}"
  location                    = var.location
  resource_group_name         = var.rg-name
  enabled_for_disk_encryption = true
  tenant_id                   = var.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = true
  tags                        = var.tags
  sku_name = "standard"

  access_policy {
    tenant_id = var.tenant_id
    object_id = var.object_id

    key_permissions = [
      "Get",
    ]

    secret_permissions = [
      "Set",
      "Get",
      "Delete",
      "Purge",
      "Recover"
    ]

    storage_permissions = [
      "Get",
    ]
  }
}

 #Private link / endpoint Key vault
module "pep_kv" {
  source = "../private-endpoint"
  rg-name = var.rg-name
  location = var.location
  pep-name = "ed-${var.env}-pep-kv-${var.business}-portal-prog"
  subnet-id = var.subnet_id
  psc-name = "ed-${var.env}-psc-kv-${var.business}-cportal-prog"
  nic-name = "ed-${var.env}-nic-kv-${var.business}-portal-prog"
  resource-id = azurerm_key_vault.kv.id
  private-dns-zone = var.private_dns_zone
  function = azurerm_key_vault.kv
  subresource_names = "vault"
  tags = var.tags
}
