resource "aws_networkmanager_dx_gateway_attachment" "networkmanager_dx_gateway_attachment" {
  core_network_id            = var.networkmanager_dx_gateway_attachment_core_network_id
  direct_connect_gateway_arn = var.networkmanager_dx_gateway_attachment_direct_connect_gateway_arn
  edge_locations             = var.networkmanager_dx_gateway_attachment_edge_locations
  routing_policy_label       = var.networkmanager_dx_gateway_attachment_routing_policy_label
  tags                       = var.networkmanager_dx_gateway_attachment_tags
}
