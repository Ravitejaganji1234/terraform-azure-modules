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

resource "azurerm_resource_group" "rg" {
  location = var.rg-location
  name     = var.rg-name
}