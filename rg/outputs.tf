output "rg-name" {
  description = "Resource Group Name"
  value = azurerm_resource_group.rg.name
}

output "rg-location" {
  description = "Resource Group Location"
  value = azurerm_resource_group.rg.location
}