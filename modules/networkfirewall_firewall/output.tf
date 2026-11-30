output "networkfirewall_firewall_arn" {
  description = "ARN that identifies the firewall"
  value       = element(concat(aws_networkfirewall_firewall.networkfirewall_firewall.*.arn, [""]), 0)
}
output "networkfirewall_firewall_id" {
  description = "ARN that identifies the firewall"
  value       = element(concat(aws_networkfirewall_firewall.networkfirewall_firewall.*.id, [""]), 0)
}
output "networkfirewall_firewall_firewall_status" {
  description = "Nested list of information about the current status of the firewall"
  value       = element(concat(aws_networkfirewall_firewall.networkfirewall_firewall.*.firewall_status, [""]), 0)
}
output "networkfirewall_firewall_transit_gateway_owner_account_id" {
  description = "The AWS account ID that owns the transit gateway"
  value       = element(concat(aws_networkfirewall_firewall.networkfirewall_firewall.*.transit_gateway_owner_account_id, [""]), 0)
}
output "networkfirewall_firewall_update_token" {
  description = "A string token used when updating a firewall"
  value       = element(concat(aws_networkfirewall_firewall.networkfirewall_firewall.*.update_token, [""]), 0)
}
