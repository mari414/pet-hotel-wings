terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "tfstate197831834"
    container_name       = "tfstate"
    key                  = "wing-prod.tfstate"
  }
}
