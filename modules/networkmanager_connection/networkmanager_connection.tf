resource "aws_networkmanager_connection" "networkmanager_connection" {
  connected_device_id = var.networkmanager_connection_connected_device_id
  connected_link_id   = var.networkmanager_connection_connected_link_id
  description         = var.networkmanager_connection_description
  device_id           = var.networkmanager_connection_device_id
  global_network_id   = var.networkmanager_connection_global_network_id
  link_id             = var.networkmanager_connection_link_id
  tags                = var.networkmanager_connection_tags
}
