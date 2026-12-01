resource "aws_networkmanager_attachment_routing_policy_label" "networkmanager_attachment_routing_policy_label" {
  attachment_id        = var.networkmanager_attachment_routing_policy_label_attachment_id
  core_network_id      = var.networkmanager_attachment_routing_policy_label_core_network_id
  routing_policy_label = var.networkmanager_attachment_routing_policy_label_routing_policy_label
}
