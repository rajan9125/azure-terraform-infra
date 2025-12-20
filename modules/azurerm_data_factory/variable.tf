variable "azurerm_data_factory" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
  }))

}