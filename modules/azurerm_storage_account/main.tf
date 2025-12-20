resource "azurerm_storage_account" "storage_account" {
  for_each                 = var.storage_account
  name                     = each.value.storage_account_name
  location                 = each.value.location
  resource_group_name      = each.value.resource_group_name
  account_replication_type = each.value.account_replication_type
  account_tier             = each.value.account_tier

}

variable "storage_account" {
  type = map(object({
    storage_account_name     = string
    resource_group_name      = string
    location                 = string
    account_replication_type = string
    account_tier             = string
  }))

}