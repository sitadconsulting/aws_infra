output "networkmanager_dx_gateway_attachment_arn" {
  description = "ARN of the attachment"
  value       = element(concat(aws_networkmanager_dx_gateway_attachment.networkmanager_dx_gateway_attachment.*.arn, [""]), 0)
}
output "networkmanager_dx_gateway_attachment_attachment_policy_rule_number" {
  description = "Policy rule number associated with the attachment"
  value       = element(concat(aws_networkmanager_dx_gateway_attachment.networkmanager_dx_gateway_attachment.*.attachment_policy_rule_number, [""]), 0)
}
output "networkmanager_dx_gateway_attachment_attachment_type" {
  description = "Type of attachment"
  value       = element(concat(aws_networkmanager_dx_gateway_attachment.networkmanager_dx_gateway_attachment.*.attachment_type, [""]), 0)
}
output "networkmanager_dx_gateway_attachment_core_network_arn" {
  description = "ARN of the core network for the attachment"
  value       = element(concat(aws_networkmanager_dx_gateway_attachment.networkmanager_dx_gateway_attachment.*.core_network_arn, [""]), 0)
}
output "networkmanager_dx_gateway_attachment_id" {
  description = "ID of the attachment"
  value       = element(concat(aws_networkmanager_dx_gateway_attachment.networkmanager_dx_gateway_attachment.*.id, [""]), 0)
}
output "networkmanager_dx_gateway_attachment_owner_account_id" {
  description = "ID of the attachment account owner"
  value       = element(concat(aws_networkmanager_dx_gateway_attachment.networkmanager_dx_gateway_attachment.*.owner_account_id, [""]), 0)
}
output "networkmanager_dx_gateway_attachment_segment_name" {
  description = "Name of the segment attachment"
  value       = element(concat(aws_networkmanager_dx_gateway_attachment.networkmanager_dx_gateway_attachment.*.segment_name, [""]), 0)
}
output "networkmanager_dx_gateway_attachment_state" {
  description = "State of the attachment"
  value       = element(concat(aws_networkmanager_dx_gateway_attachment.networkmanager_dx_gateway_attachment.*.state, [""]), 0)
}
