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

  env              = "dev"
  owner            = "mariam"
  location         = "uaenorth"
  wing_name        = "owels home"
  guests           = ["test1", "guess", "holla"]
  replication_type = "LRS"
}

output "url" {
  value = module.wing.url
}
