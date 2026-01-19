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

resource "azurerm_service_plan" "asp" {
  location            = var.asp-location
  name                = var.asp-name
  os_type             = "Linux"
  resource_group_name = var.asp-rg
  sku_name            = "F1"
}
