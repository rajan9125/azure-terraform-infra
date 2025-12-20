resource "azurerm_data_factory" "factory" {
  for_each            = var.azurerm_data_factory
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location

}
