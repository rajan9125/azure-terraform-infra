resource "azurerm_bastion_host" "bastion" {
  for_each            = var.bastion
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                 = "${each.value.name}-ipconfig"
    subnet_id            = data.azurerm_subnet.subnetid[each.key].id
    public_ip_address_id = data.azurerm_public_ip.datablokip[each.key].id
  }
}


