resource "aws_networkmanager_connect_peer" "networkmanager_connect_peer" {
  connect_attachment_id = var.networkmanager_connect_peer_connect_attachment_id
  core_network_address  = var.networkmanager_connect_peer_core_network_address
  inside_cidr_blocks    = var.networkmanager_connect_peer_inside_cidr_blocks
  peer_address          = var.networkmanager_connect_peer_peer_address
  subnet_arn            = var.networkmanager_connect_peer_subnet_arn
  tags                  = var.networkmanager_connect_peer_tags

  dynamic "bgp_options" {
    for_each = var.networkmanager_connect_peer_bgp_options
      content {
        peer_asn = bgp_options.value["peer_asn"]
      }
  }

}
