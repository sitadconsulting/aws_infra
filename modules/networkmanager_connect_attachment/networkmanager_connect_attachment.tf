resource "aws_networkmanager_connect_attachment" "networkmanager_connect_attachment" {
  core_network_id         = var.networkmanager_connect_attachment_core_network_id
  edge_location           = var.networkmanager_connect_attachment_edge_location
  routing_policy_label    = var.networkmanager_connect_attachment_routing_policy_label
  transport_attachment_id = var.networkmanager_connect_attachment_transport_attachment_id
  tags                    = var.networkmanager_connect_attachment_tags
  
  dynamic "options" {
    for_each = var.networkmanager_connect_attachment_options
      content {
        protocol = options.value["protocol"]
      }
  }
}
