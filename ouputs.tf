output "nat_gateway_id" {
  description = "The resource ID of the created Azure NAT Gateway."
  value       = azurerm_nat_gateway.this.id
}


output "nat_gateway_ids_by_zone" {
  value = {
    for key, gw in azurerm_nat_gateway.this :
    local.nat_gateway_config[key].zone => gw.id
  }
}
