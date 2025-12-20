terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.39.0"
    }
  }
  backend "azurerm" {
    resource_group_name = "Devrg855"
    storage_account_name = "storage94"
    container_name = "containerrs446"
    key = "dev.tfstate"
  }
}
provider "azurerm" {
  features {}
  subscription_id = "85002d33-efb7-4e6a-8e6d-7457837654e2"
}