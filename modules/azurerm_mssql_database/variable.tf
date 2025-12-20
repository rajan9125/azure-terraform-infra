variable "azurerm_mssql_database" {
  type = map(object({
    mssqldb_name        = string
    resource_group_name = string
    collation           = string
    sku_name            = string
    max_size_gb         = string
    sql_server_name = string
    zone_redundant      = string
  }))
}
