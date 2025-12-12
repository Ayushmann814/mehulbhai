resource "azurerm_storage_account" "stg-tf"{
    name = var.stg
  location = var.location
  account_replication_type = var.account_replication_type
  account_tier = "Premium"
  resource_group_name = "rg-101"
}