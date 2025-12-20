variable "sql_server91" {
  type = map(object({
    sql_server_name              = string
    location                     = string
    resource_group_name          = string
    administrator_login          = string
    administrator_login_password = string
    version                      = string
    minimum_tls_version          = string
  }))
}
