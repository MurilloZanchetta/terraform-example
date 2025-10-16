resource "random_string" "suffix" {
  length  = 4
  upper   = false
  special = false
}

resource "azurerm_storage_account" "sa" {
  name                     = "stgname01dev${random_string.suffix.result}"
  location                 = var.location
  resource_group_name      = var.rg-name
  tags = var.tags
  account_tier             = "Standard"
  account_replication_type = "LRS"
  public_network_access_enabled = true
}


#Private link / endpoint Storage
module "pep_storage" {
  source = "../private-endpoint"
  rg-name = var.rg-name
  location = var.location
  pep-name = "ed-${var.env}-pep-stg-${var.business}-portal-prog"
  subnet-id = var.subnet-id
  psc-name = "ed-${var.env}-psc-stg-${var.business}-portal-prog"
  nic-name = "ed-${var.env}-nic-stg-${var.business}-portal-prog"
  resource-id = azurerm_storage_account.sa.id
  private-dns-zone = var.private-dns-zone
  subresource_names = "blob"
  function = azurerm_storage_account.sa
  tags = var.tags
}

#Private link / endpoint Queue
module "pep_queue_storage" {
  source = "../private-endpoint"
  rg-name = var.rg-name
  location = var.location
  pep-name = "ed-${var.env}-pep-queue-${var.business}-portal-prog"
  subnet-id = var.subnet-id
  psc-name = "ed-${var.env}-psc-queue-${var.business}-portal-prog"
  nic-name = "ed-${var.env}-nic-queue-${var.business}-portal-prog"
  resource-id = azurerm_storage_account.sa.id
  private-dns-zone = var.private-dns-zone-queue
  subresource_names = "queue"
  function = azurerm_storage_account.sa
  tags = var.tags
}

#Private link / endpoint Table
module "pep_table_storage" {
  source = "../private-endpoint"
  rg-name = var.rg-name
  location = var.location
  pep-name = "ed-${var.env}-pep-table-${var.business}-portal-prog"
  subnet-id = var.subnet-id
  psc-name = "ed-${var.env}-psc-table-${var.business}-portal-prog"
  nic-name = "ed-${var.env}-nic-table-${var.business}-portal-prog"
  resource-id = azurerm_storage_account.sa.id
  private-dns-zone = var.private-dns-zone-table
  subresource_names = "table"
  function = azurerm_storage_account.sa
  tags = var.tags
}

#Private link / endpoint File
module "pep_file_storage" {
  source = "../private-endpoint"
  rg-name = var.rg-name
  location = var.location
  pep-name = "ed-${var.env}-pep-file-${var.business}-portal-prog"
  subnet-id = var.subnet-id
  psc-name = "ed-${var.env}-psc-file-${var.business}-portal-prog"
  nic-name = "ed-${var.env}-nic-file-${var.business}-portal-prog"
  resource-id = azurerm_storage_account.sa.id
  private-dns-zone = var.private-dns-zone-file
  subresource_names = "file"
  function = azurerm_storage_account.sa
  tags = var.tags
}