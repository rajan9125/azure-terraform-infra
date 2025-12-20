  resource "azurerm_virtual_network" "vnet91" {
    for_each            = var.azurerm_virtual_network
    name                = each.value.name
    resource_group_name = each.value.resource_group_name
    location            = each.value.location
    address_space       = each.value.address_space
    tags = each.value.tags

    dynamic "subnet"  {
      for_each = each.value.subnet
      content {
      name             = subnet.value.name
      address_prefixes = subnet.value.address_prefixes
        
      }
    }
  }


