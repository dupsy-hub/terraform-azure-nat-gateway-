output "nat_gateway_id" {
  description = "The resource ID of the created Azure NAT Gateway."
  value       = azurerm_nat_gateway.this.id
}

output "public_ip_address_id" {
  description = "The resource ID of the Public IP address created for the NAT Gateway."
  value       = azurerm_public_ip.this.id
}

output "public_ip_address" {
  description = "The static public IP address assigned to the NAT Gateway."
  value       = azurerm_public_ip.this.ip_address
}