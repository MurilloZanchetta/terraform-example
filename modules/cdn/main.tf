#----------------
# CDN
#----------------
resource "azurerm_storage_account" "cdn" {
  name                     = var.storage_account_name
  resource_group_name      = var.rg-name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  access_tier              = "Hot"
  public_network_access_enabled = true
  tags = var.tags
}


 #Private link / endpoint CDN
module "pep_cdn" {
  source = "../private-endpoint"
  rg-name = var.rg-name
  location = var.location
  pep-name = "ed-${var.env}-pep-cdn-${var.business}-cmer-portal-prog"
  subnet-id = var.subnet-id
  psc-name = "ed-${var.env}-psc-cdn-${var.business}-cmer-portal-prog"
  nic-name = "ed-${var.env}-nic-cdn-${var.business}-cmer-portal-prog"
  resource-id = azurerm_storage_account.cdn.id
  private-dns-zone = var.private-dns-zone
  subresource_names = "blob"
  function = azurerm_storage_account.cdn
  tags = var.tags
}

resource "azurerm_storage_container" "cdn" {
  name                  = var.storage_container_name
  storage_account_name  = azurerm_storage_account.cdn.name
  container_access_type = "container"
}

resource "azurerm_cdn_profile" "cdn" {
  name                = var.cdn_profile_name
  resource_group_name = var.rg-name
  location            = var.location
  sku                 = "Standard_Microsoft"
  tags = var.tags
}


resource "azurerm_cdn_endpoint" "cdn" {
  name                = var.cdn_endpoint_name
  profile_name        = azurerm_cdn_profile.cdn.name
  resource_group_name = var.rg-name
  location            = var.location
  tags = var.tags
  origin_host_header  = azurerm_storage_account.cdn.primary_blob_host


 origin {
    name      = var.cdn_endpoint_name
    host_name = azurerm_storage_account.cdn.primary_blob_host
  }
}