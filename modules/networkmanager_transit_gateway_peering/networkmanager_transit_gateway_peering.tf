resource "aws_networkmanager_transit_gateway_peering" "networkmanager_transit_gateway_peering" {
  core_network_id     = var.networkmanager_transit_gateway_peering_core_network_id
  transit_gateway_arn = var.networkmanager_transit_gateway_peering_transit_gateway_arn
  tags                = var.networkmanager_transit_gateway_peering_tags
}
