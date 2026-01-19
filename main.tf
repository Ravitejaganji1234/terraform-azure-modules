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

module "rg" {
  source      = "./rg"
  rg-location = "centralindia"
  rg-name     = "ravirg"
}

module "asp" {
  source       = "./asp"
  asp-name     = "raviasp"
  asp-location = module.rg.rg-location
  asp-rg       = module.rg.rg-name
}

module "as" {
  source      = "./app-service"
  as-location = module.rg.rg-location
  as-name     = "raviappservice"
  as-rg       = module.rg.rg-name
  asp-id      = module.asp.asp-id-for-as
}