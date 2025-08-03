provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "example" {
  name     = var.resource_group_name
  location = var.location
}

module "nat_gateway" {
  source = "../../"

  name                = "my-zonal-nat-gateway"
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location
  nat_gateway_count   = 2

  # Spreading the NAT gateway across multiple zones increases its resilience.
  availability_zones = ["1", "2", "3"]

  idle_timeout_in_minutes = 10

  tags = {
    "Environment" = "Example"
    "ManagedBy"   = "Terraform"
  }
}