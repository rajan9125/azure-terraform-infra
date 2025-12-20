resource "azurerm_mssql_database" "mysql2" {
  for_each       = var.azurerm_mssql_database
  name           = each.value.mssqldb_name
  server_id      = data.azurerm_mssql_server.mssql[each.key].id
  collation      = each.value.collation
  sku_name       = each.value.sku_name
  max_size_gb    = each.value.max_size_gb
  zone_redundant = each.value.zone_redundant
}

