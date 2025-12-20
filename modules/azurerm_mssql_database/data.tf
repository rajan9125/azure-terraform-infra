data "azurerm_mssql_server" "mssql" {
  for_each            = var.azurerm_mssql_database
  name                = each.value.sql_server_name
  resource_group_name = each.value.resource_group_name
}
