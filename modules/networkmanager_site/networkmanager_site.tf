resource "aws_networkmanager_site" "networkmanager_site" {
  description       = var.networkmanager_site_description
  global_network_id = var.networkmanager_site_global_network_id
  tags              = var.networkmanager_site_tags

  dynamic "location" {
    for_each = var.networkmanager_site_location
      content {
        address   = location.value["address"]
        latitude  = location.value["latitude"]
        longitude = location.value["longitude"]
      }
  }
}
