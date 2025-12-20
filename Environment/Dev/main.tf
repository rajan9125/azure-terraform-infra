module "resource_group" {
  source         = "../../modules/azurerm_resource_group"
  resource_group = var.resource_group
}

#.............................Azurerm_Virtual_Network.............................

module "azurerm_virtual_network" {
  source                  = "../../modules/azurerm_Networking"
  depends_on              = [module.resource_group]
  azurerm_virtual_network = var.azurerm_virtual_network
}
module "virtual_machine" {
  depends_on      = [module.resource_group, module.azurerm_virtual_network]
  source          = "../../modules/azurerm_virtual_machine"
  virtual_machine = var.virtual_machine

}

#.............................Azure_Storage_Account.............................

module "azurerm_storage_account" {
  depends_on      = [module.resource_group]
  source          = "../../modules/azurerm_storage_account"
  storage_account = var.storage_account
}

# #.............................Azurerm_Data_Factory.............................
module "azurerm_data_factory" {
  depends_on           = [module.resource_group]
  source               = "../../modules/azurerm_data_factory"
  azurerm_data_factory = var.azurerm_data_factory

}

#..................................Public_IP..............................

module "azurerm_public_ip" {

  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_public_ip"
  public_ip  = var.public_ip
}

module "azurerm_mssql_server" {
  source       = "../../modules/azurerm_mssql_server"
  sql_server91 = var.sql_server91
  depends_on   = [module.resource_group]

}


module "azurerm_mssql_database" {
  source                 = "../../modules/azurerm_mssql_database"
  azurerm_mssql_database = var.azurerm_mssql_database
  depends_on             = [module.azurerm_mssql_server]
}

module "azurerm_key_vault" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_key_vaults"
  kv9125     = var.kv9125
}

#.................................Azure Bastion ........................................



module "azurerm_bastion_host" {
  source     = "../../modules/azurerm_bastion"
  depends_on = [module.resource_group, module.azurerm_virtual_network, module.azurerm_public_ip]
  bastion    = var.bastion
}
