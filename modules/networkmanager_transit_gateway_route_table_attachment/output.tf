output "networkmanager_transit_gateway_route_table_attachment_arn" {
  description = "ARN of the attachment"
  value       = element(concat(aws_networkmanager_transit_gateway_route_table_attachment.networkmanager_transit_gateway_route_table_attachment.*.arn, [""]), 0)
}
output "networkmanager_transit_gateway_route_table_attachment_attachment_policy_rule_number" {
  description = "Policy rule number associated with the attachment"
  value       = element(concat(aws_networkmanager_transit_gateway_route_table_attachment.networkmanager_transit_gateway_route_table_attachment.*.attachment_policy_rule_number, [""]), 0)
}
output "networkmanager_transit_gateway_route_table_attachment_attachment_type" {
  description = "Type of attachment"
  value       = element(concat(aws_networkmanager_transit_gateway_route_table_attachment.networkmanager_transit_gateway_route_table_attachment.*.attachment_type, [""]), 0)
}
output "networkmanager_transit_gateway_route_table_attachment_core_network_arn" {
  description = "ARN of a core network"
  value       = element(concat(aws_networkmanager_transit_gateway_route_table_attachment.networkmanager_transit_gateway_route_table_attachment.*.core_network_arn, [""]), 0)
}
output "networkmanager_transit_gateway_route_table_attachment_core_network_id" {
  description = "ID of the core network"
  value       = element(concat(aws_networkmanager_transit_gateway_route_table_attachment.networkmanager_transit_gateway_route_table_attachment.*.core_network_id, [""]), 0)
}
output "networkmanager_transit_gateway_route_table_attachment_edge_location" {
  description = "Edge location for the peer"
  value       = element(concat(aws_networkmanager_transit_gateway_route_table_attachment.networkmanager_transit_gateway_route_table_attachment.*.edge_location, [""]), 0)
}
output "networkmanager_transit_gateway_route_table_attachment_id" {
  description = "ID of the attachment"
  value       = element(concat(aws_networkmanager_transit_gateway_route_table_attachment.networkmanager_transit_gateway_route_table_attachment.*.id, [""]), 0)
}
output "networkmanager_transit_gateway_route_table_attachment_owner_account_id" {
  description = "ID of the attachment account owner"
  value       = element(concat(aws_networkmanager_transit_gateway_route_table_attachment.networkmanager_transit_gateway_route_table_attachment.*.owner_account_id, [""]), 0)
}
output "networkmanager_transit_gateway_route_table_attachment_resource_arn" {
  description = "Attachment resource ARN"
  value       = element(concat(aws_networkmanager_transit_gateway_route_table_attachment.networkmanager_transit_gateway_route_table_attachment.*.resource_arn, [""]), 0)
}
output "networkmanager_transit_gateway_route_table_attachment_segment_name" {
  description = "Name of the segment attachment"
  value       = element(concat(aws_networkmanager_transit_gateway_route_table_attachment.networkmanager_transit_gateway_route_table_attachment.*.segment_name, [""]), 0)
}
output "networkmanager_transit_gateway_route_table_attachment_state" {
  description = "State of the attachment"
  value       = element(concat(aws_networkmanager_transit_gateway_route_table_attachment.networkmanager_transit_gateway_route_table_attachment.*.state, [""]), 0)
}
