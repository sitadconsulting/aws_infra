output "networkmanager_core_network_arn" {
  description = "Core Network ARN"
  value       = element(concat(aws_networkmanager_core_network.networkmanager_core_network.*.arn, [""]), 0)
}
output "networkmanager_core_network_created_at" {
  description = "Timestamp when a core network was created"
  value       = element(concat(aws_networkmanager_core_network.networkmanager_core_network.*.created_at, [""]), 0)
}
output "networkmanager_core_network_edges" {
  description = "One or more blocks detailing the edges within a core network"
  value       = element(concat(aws_networkmanager_core_network.networkmanager_core_network.*.edges, [""]), 0)
}
output "networkmanager_core_network_id" {
  description = "Core Network ID"
  value       = element(concat(aws_networkmanager_core_network.networkmanager_core_network.*.id, [""]), 0)
}
output "networkmanager_core_network_segments" {
  description = "Core Network ID"
  value       = element(concat(aws_networkmanager_core_network.networkmanager_core_network.*.segments, [""]), 0)
}
output "networkmanager_core_network_state" {
  description = "Current state of a core network"
  value       = element(concat(aws_networkmanager_core_network.networkmanager_core_network.*.state, [""]), 0)
}
