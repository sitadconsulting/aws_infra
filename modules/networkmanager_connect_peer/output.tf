output "networkmanager_connect_peer_arn" {
  description = "ARN of the Connect peer"
  value       = element(concat(aws_networkmanager_connect_peer.networkmanager_connect_peer.*.arn, [""]), 0)
}
output "networkmanager_connect_peer_configuration" {
  description = "Configuration of the Connect peer"
  value       = element(concat(aws_networkmanager_connect_peer.networkmanager_connect_peer.*.configuration, [""]), 0)
}
output "networkmanager_connect_peer_connect_peer_id" {
  description = "ID of the Connect peer"
  value       = element(concat(aws_networkmanager_connect_peer.networkmanager_connect_peer.*.connect_peer_id, [""]), 0)
}
output "networkmanager_connect_peer_core_network_id" {
  description = "ID of a core network"
  value       = element(concat(aws_networkmanager_connect_peer.networkmanager_connect_peer.*.core_network_id, [""]), 0)
}
output "networkmanager_connect_peer_created_at" {
  description = "Timestamp when the Connect peer was created"
  value       = element(concat(aws_networkmanager_connect_peer.networkmanager_connect_peer.*.created_at, [""]), 0)
}
output "networkmanager_connect_peer_edge_location" {
  description = "Region where the peer is located"
  value       = element(concat(aws_networkmanager_connect_peer.networkmanager_connect_peer.*.edge_location, [""]), 0)
}
output "networkmanager_connect_peer_state" {
  description = "State of the Connect peer"
  value       = element(concat(aws_networkmanager_connect_peer.networkmanager_connect_peer.*.state, [""]), 0)
}
