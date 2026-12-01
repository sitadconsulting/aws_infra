output "networkmanager_attachment_accepter_attachment_policy_rule_number" {
  description = "Policy rule number associated with the attachment"
  value       = element(concat(aws_networkmanager_attachment_accepter.networkmanager_attachment_accepter.*.attachment_policy_rule_number, [""]), 0)
}
output "networkmanager_attachment_accepter_core_network_arn" {
  description = "ARN of the core network"
  value       = element(concat(aws_networkmanager_attachment_accepter.networkmanager_attachment_accepter.*.core_network_arn, [""]), 0)
}
output "networkmanager_attachment_accepter_core_network_id" {
  description = "ID of the core network"
  value       = element(concat(aws_networkmanager_attachment_accepter.networkmanager_attachment_accepter.*.core_network_id, [""]), 0)
}
output "networkmanager_attachment_accepter_edge_location" {
  description = "Region where the edge is located. This is returned for all attachment types except Direct Connect gateway attachments, which instead return edge_locations"
  value       = element(concat(aws_networkmanager_attachment_accepter.networkmanager_attachment_accepter.*.edge_location, [""]), 0)
}
output "networkmanager_attachment_accepter_edge_locations" {
  description = "Edge locations that the Direct Connect gateway is associated with. This is returned only for Direct Connect gateway attachments. All other attachment types return edge_location"
  value       = element(concat(aws_networkmanager_attachment_accepter.networkmanager_attachment_accepter.*.edge_locations, [""]), 0)
}
output "networkmanager_attachment_accepter_owner_account_id" {
  description = "ID of the attachment account owner"
  value       = element(concat(aws_networkmanager_attachment_accepter.networkmanager_attachment_accepter.*.owner_account_id, [""]), 0)
}
output "networkmanager_attachment_accepter_resource_arn" {
  description = "Attachment resource ARN"
  value       = element(concat(aws_networkmanager_attachment_accepter.networkmanager_attachment_accepter.*.resource_arn, [""]), 0)
}
output "networkmanager_attachment_accepter_segment_name" {
  description = "Name of the segment attachment"
  value       = element(concat(aws_networkmanager_attachment_accepter.networkmanager_attachment_accepter.*.segment_name, [""]), 0)
}
output "networkmanager_attachment_accepter_state" {
  description = "State of the attachment"
  value       = element(concat(aws_networkmanager_attachment_accepter.networkmanager_attachment_accepter.*.state, [""]), 0)
}
