resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_resource_group" "test" {
  name     = "Test"
  location = var.location
  tags = {
    "Environment": "Development"
  }
}