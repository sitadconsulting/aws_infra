resource "aws_networkmanager_link" "networkmanager_link" {
  description       = var.networkmanager_link_description
  global_network_id = var.networkmanager_link_global_network_id
  provider_name     = var.networkmanager_link_provider_name
  site_id           = var.networkmanager_link_site_id
  tags              = var.networkmanager_link_tags
  type              = var.networkmanager_link_type

  dynamic "bandwidth" {
    for_each = var.networkmanager_link_bandwidth
      content {
        download_speed = bandwidth.value["download_speed"]
        upload_speed   = bandwidth.value["upload_speed"]
      }
  }
}
