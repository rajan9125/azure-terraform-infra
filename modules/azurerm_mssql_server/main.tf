resource "azurerm_mssql_server" "sql_server" {
  for_each                     = var.sql_server91
  name                         = each.value.sql_server_name
  resource_group_name          = each.value.resource_group_name
  location                     = each.value.location
  administrator_login_password = each.value.administrator_login_password
  administrator_login          = each.value.administrator_login
  version                      = each.value.version
  minimum_tls_version          = each.value.minimum_tls_version
}

