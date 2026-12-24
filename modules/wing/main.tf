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

resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}

locals {
  tags = {
    owner = var.owner
    wing  = var.wing_name
    env   = var.env
  }
}

resource "azurerm_resource_group" "wing" {
  name     = "rg-${lower(replace(var.wing_name, " ", ""))}-${var.env}"
  location = var.location
  tags     = local.tags
}

resource "azurerm_storage_account" "wing" {
  name                     = "wing${var.env}${random_string.suffix.result}"
  resource_group_name      = azurerm_resource_group.wing.name
  location                 = azurerm_resource_group.wing.location
  account_tier             = "Standard"
  account_replication_type = var.replication_type
  tags                     = local.tags

  static_website {
    index_document = "index.html"
  }
}

resource "azurerm_storage_blob" "welcome" {
  name                   = "index.html"
  storage_account_name   = azurerm_storage_account.wing.name
  storage_container_name = "$web"
  type                   = "Block"
  content_type           = "text/html"

  source_content = <<-HTML
    <meta charset="utf-8">
    <h1>Welcome to ${var.wing_name}! 🐾</h1>
    <p>Owner: ${var.owner}</p>
    <p>Guests: ${join(", ", var.guests)}</p>
    <p>Check-in time: ${var.check_in_time}</p>
  HTML
}
