resource "aws_odb_network_peering_connection" "odb_network_peering_connection" {
  display_name       = var.odb_network_peering_connection_display_name
  odb_network_arn    = var.odb_network_peering_connection_odb_network_arn
  odb_network_id     = var.odb_network_peering_connection_odb_network_id
  peer_network_cidrs = var.odb_network_peering_connection_peer_network_cidrs
  peer_network_id    = var.odb_network_peering_connection_peer_network_id
  tags               = var.odb_network_peering_connection_tags
}
