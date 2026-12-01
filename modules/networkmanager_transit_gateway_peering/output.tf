output "networkmanager_transit_gateway_peering_arn" {
  description = "Peering ARN"
  value       = element(concat(aws_networkmanager_transit_gateway_peering.networkmanager_transit_gateway_peering.*.arn, [""]), 0)
}
output "networkmanager_transit_gateway_peering_core_network_arn" {
  description = "ARN of the core network"
  value       = element(concat(aws_networkmanager_transit_gateway_peering.networkmanager_transit_gateway_peering.*.core_network_arn, [""]), 0)
}
output "networkmanager_transit_gateway_peering_edge_location" {
  description = "Edge location for the peer"
  value       = element(concat(aws_networkmanager_transit_gateway_peering.networkmanager_transit_gateway_peering.*.edge_location, [""]), 0)
}
output "networkmanager_transit_gateway_peering_id" {
  description = "Peering ID"
  value       = element(concat(aws_networkmanager_transit_gateway_peering.networkmanager_transit_gateway_peering.*.id, [""]), 0)
}
output "networkmanager_transit_gateway_peering_owner_account_id" {
  description = "ID of the account owner"
  value       = element(concat(aws_networkmanager_transit_gateway_peering.networkmanager_transit_gateway_peering.*.owner_account_id, [""]), 0)
}
output "networkmanager_transit_gateway_peering_peering_type" {
  description = "Type of peering. This will be TRANSIT_GATEWAY"
  value       = element(concat(aws_networkmanager_transit_gateway_peering.networkmanager_transit_gateway_peering.*.peering_type, [""]), 0)
}
output "networkmanager_transit_gateway_peering_peering_resource_arn" {
  description = "Resource ARN of the peer"
  value       = element(concat(aws_networkmanager_transit_gateway_peering.networkmanager_transit_gateway_peering.*.resource_arn, [""]), 0)
}
output "networkmanager_transit_gateway_peering_peering_transit_gateway_peering_attachment_id" {
  description = "ID of the transit gateway peering attachment"
  value       = element(concat(aws_networkmanager_transit_gateway_peering.networkmanager_transit_gateway_peering.*.transit_gateway_peering_attachment_id, [""]), 0)
}
