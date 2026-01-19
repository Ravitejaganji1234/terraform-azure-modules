terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.32.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "f1f8ac17-40f9-4ab8-9125-b7c5023c2ace"
}

resource "azurerm_linux_web_app" "as" {
  location            = var.as-location
  name                = var.as-name
  resource_group_name = var.as-rg
  service_plan_id     = var.asp-id
  site_config {
    always_on = false
    application_stack {
      node_version = "20-lts"
    }
  }
}
