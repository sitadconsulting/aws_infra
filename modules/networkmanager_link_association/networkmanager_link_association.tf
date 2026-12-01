resource "aws_networkmanager_link_association" "networkmanager_link_association" {
  device_id         = var.networkmanager_link_association_device_id
  global_network_id = var.networkmanager_link_association_global_network_id
  link_id           = var.networkmanager_link_association_link_id
}
