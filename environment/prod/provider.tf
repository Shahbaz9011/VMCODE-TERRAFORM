terraform {
    required_providers {
        azurerm = {
            version = "5.12.0"
            source = "hashicorp/azurerm"
        }
    }
  backend "azurerm" {
  resource_group_name  = "STORAGE_ACCOUNT_RG01_ESTIND"
  storage_account_name = "storageaccountbackend01"
  container_name       = "newcontainer"
  key                  = "terraform.prodtfstate"
  }
}


provider "azurerm" {
features {}
}


