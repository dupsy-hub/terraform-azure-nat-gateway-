output "nat_gateway_ids_by_zone" {
  value = {
    for key, gw in azurerm_nat_gateway.this :
    local.nat_gateway_config[key].zone => gw.id
  }
}

