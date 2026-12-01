resource "aws_networkmanager_transit_gateway_connect_peer_association" "networkmanager_transit_gateway_connect_peer_association" o{
  device_id                        = var.networkmanager_transit_gateway_connect_peer_association_device_id
  global_network_id                = var.networkmanager_transit_gateway_connect_peer_association_global_network_id
  link_id                          = var.networkmanager_transit_gateway_connect_peer_association_link_id
  transit_gateway_connect_peer_arn = var.networkmanager_transit_gateway_connect_peer_association_transit_gateway_connect_peer_arn
}
