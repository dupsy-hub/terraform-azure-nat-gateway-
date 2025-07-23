# terraform-azure-nat-gateway### **README for `terraform-azure-nat-gateway`**

````markdown
# Terraform Azure NAT Gateway Module

This module provisions an Azure NAT Gateway and its required public IP resources. It simplifies outbound-only internet connectivity for subnets within a Virtual Network (VNet). Once associated with a subnet, all outbound traffic will use the static public IP address of this NAT Gateway.

## Features

- Provisions an Azure NAT Gateway with a Standard SKU.
- Creates and associates a Standard SKU, static Public IP address.
- Supports deployment across multiple Availability Zones for high availability.
- Allows configuration of the TCP idle timeout.
- Applies a consistent set of tags to all created resources.

## Usage Example

The following example creates a resource group and then deploys a new NAT Gateway within it, configured to be resilient across two availability zones.

```terraform
# 1. Create a resource group
resource "azurerm_resource_group" "example" {
  name     = "rg-nat-gateway-example"
  location = "East US"
}

# 2. Use the module to create the NAT Gateway
module "nat_gateway" {
  source = "path/to/terraform-azure-nat-gateway"

  name                = "my-production-nat-gateway"
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location

  # Spread the NAT gateway across multiple zones for high availability
  availability_zones = ["1", "2"]

  # Set a custom TCP idle timeout
  idle_timeout_in_minutes = 10

  tags = {
    Environment = "Production"
    ManagedBy   = "Terraform"
  }
}

# The output `nat_gateway_id` can then be used to associate with a subnet
# resource "azurerm_subnet_nat_gateway_association" "example" {
#   subnet_id      = "your_subnet_id"
#   nat_gateway_id = module.nat_gateway.nat_gateway_id
# }

```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|:----:|:-----:|:-----:|
| `name` | The name for the NAT Gateway and a prefix for its associated resources. | `string` | - | yes |
| `resource_group_name` | The name of the Azure Resource Group in which to create the resources. | `string` | - | yes |
| `location` | The Azure region where the resources will be created (e.g., 'East US'). | `string` | - | yes |
| `idle_timeout_in_minutes` | The idle timeout for TCP connections, in minutes. Must be between 4 and 120. | `number` | `4` | no |
| `availability_zones` | A list of Availability Zones to spread the NAT Gateway and Public IP across. E.g., `["1", "2"]`. | `list(string)`| `null` | no |
| `tags` | A map of tags to assign to the created resources. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| `nat_gateway_id` | The resource ID of the created Azure NAT Gateway. This is used for associating with a subnet. |
| `public_ip_address_id` | The resource ID of the Public IP address created for the NAT Gateway. |
| `public_ip_address` | The static public IP address assigned to the NAT Gateway. |