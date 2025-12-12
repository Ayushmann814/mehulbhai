resource "azurerm_resource_group" "rg-tf" {
  name = var.rg
  location = var.location
}

variable "rg"{}
variable "location"{}