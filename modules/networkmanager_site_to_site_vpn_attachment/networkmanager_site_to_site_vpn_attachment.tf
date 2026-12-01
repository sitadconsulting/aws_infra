resource "aws_networkmanager_site_to_site_vpn_attachment" "networkmanager_site_to_site_vpn_attachment" {
  core_network_id      = var.networkmanager_site_to_site_vpn_attachment_core_network_id
  vpn_connection_arn   = var.networkmanager_site_to_site_vpn_attachment_vpn_connection_arn
  routing_policy_label = var.networkmanager_site_to_site_vpn_attachment_routing_policy_label
  tags                 = var.networkmanager_site_to_site_vpn_attachment_tags
}
