resource "aws_networkmanager_prefix_list_association" "networkmanager_prefix_list_association" {
  core_network_id   = var.networkmanager_prefix_list_association_core_network_id
  prefix_list_alias = var.networkmanager_prefix_list_association_prefix_list_alias
  prefix_list_arn   = var.networkmanager_prefix_list_association_prefix_list_arn 
}
