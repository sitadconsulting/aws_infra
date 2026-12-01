output "networkmanager_core_network_policy_attachment_state" {
  description = "Current state of a core network"
  value       = element(concat(aws_networkmanager_core_network_policy_attachment.networkmanager_core_network_policy_attachment.*.state, [""]), 0)
}
