resource "aws_networkmanager_core_network" "networkmanager_core_network" {
  base_policy_document = var.networkmanager_core_network_base_policy_document
  base_policy_regions  = var.networkmanager_core_network_base_policy_regions
  create_base_policy   = var.networkmanager_core_network_create_base_policy
  description          = var.networkmanager_core_network_description
  global_network_id    = var.networkmanager_core_network_global_network_id
  tags                 = var.networkmanager_core_network_tags
}
