resource "azurerm_network_interface" "nic" {
  for_each            = var.virtual_machine
  name                = each.value.nic-name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name


  dynamic "ip_configuration" {
    for_each = { 
      internal = {
        name = "internal"
      }
    }
    content {
      name                          = ip_configuration.value.name
      subnet_id                     = data.azurerm_subnet.subnetid[each.key].id
      private_ip_address_allocation = "Dynamic"
    }
  }
}


resource "azurerm_linux_virtual_machine" "vmfrontend" {
  for_each            = var.virtual_machine
  name                = each.value.virtual_machine_name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  size                = each.value.size
  admin_username      = each.value.admin_username
  admin_password      = each.value.admin_password
  disable_password_authentication = false 
  network_interface_ids = [
    azurerm_network_interface.nic[each.key].id
  ]
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = each.value.source_image_reference.publisher
    offer     = each.value.source_image_reference.offer
    sku       = each.value.source_image_reference.sku
    version   = each.value.source_image_reference.version
  }
}
