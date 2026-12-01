resource "aws_networkmanager_global_network" "networkmanager_global_network" {
  description = var.networkmanager_global_network_description
  tags        = var.networkmanager_global_network_tags
}
