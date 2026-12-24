terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "azurerm" {
  features {}
}

module "wing" {
  source = "../../modules/wing"

  env              = "prod"
  owner            = "mariam"
  location         = "uaenorth"
  wing_name        = "owels home"
  guests           = ["Still", "Biscuit", "icognito"]
  replication_type = "GRS"
}

output "url" {
  value = module.wing.url
}
