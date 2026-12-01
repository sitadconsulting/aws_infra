resource "aws_networkmanager_transit_gateway_route_table_attachment" "networkmanager_transit_gateway_route_table_attachment" {
  peering_id                      = var.networkmanager_transit_gateway_route_table_attachment_peering_id
  routing_policy_label            = var.networkmanager_transit_gateway_route_table_attachment_routing_policy_label
  tags                            = var.networkmanager_transit_gateway_route_table_attachment_tags
  transit_gateway_route_table_arn = var.networkmanager_transit_gateway_route_table_attachment_transit_gateway_route_table_arn
}
