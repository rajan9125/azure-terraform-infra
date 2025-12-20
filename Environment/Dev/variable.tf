#........................................................Resource_Group..........................


variable "resource_group" {
  type = map(object({
    name       = string
    location   = string
    managed_by = string
    tags       = map(string)
  }))

}
#........................................................virtual Network..........................


variable "azurerm_virtual_network" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    tags                = optional(map(string))

    subnet = list(object({
      name             = string
      address_prefixes = list(string)
    }))
  }))
}
#........................................................virtual Machine..........................

variable "virtual_machine" {
  type = map(object({
    nic-name               = string
    location               = string
    resource_group_name    = string
    virtual_machine_name   = string
    size                   = string
    admin_username         = string
    admin_password         = string
    subnet_name            = string
    virtual_network_name   = string
    source_image_reference = map(string)
  }))
}

#...................................................Storage Account....................................

variable "storage_account" {
  type = map(object({
    storage_account_name     = string
    resource_group_name      = string
    location                 = string
    account_replication_type = string
    account_tier             = string
  }))

}

# #........................... Azure_Data_Factory(ADF)................................

variable "azurerm_data_factory" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
  }))
}
#......................................................Public IP...........................................

variable "public_ip" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    sku                 = string
    allocation_method   = string
  }))

}
# #.............................MSSQL_SERVER...................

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

#.............................................MSSQL Database............................

variable "azurerm_mssql_database" {
  type = map(object({
    mssqldb_name        = string
    resource_group_name = string
    sql_server_name     = string
    collation           = string
    sku_name            = string
    max_size_gb         = string
    zone_redundant      = string
  }))
}

#..............................................Key Vaults..............................................


variable "kv9125" {
  type = map(object({
    kv_name                     = string
    resource_group_name         = string
    location                    = string
    enabled_for_disk_encryption = string
    soft_delete_retention_days  = number
    purge_protection_enabled    = string

  }))
}

# #.............................Bastion...................

variable "bastion" {
  type = map(object({
    name                 = string
    location             = string
    resource_group_name  = string
    public_ip_name       = string
    subnet_name          = string
    virtual_network_name = string
  }))
}
