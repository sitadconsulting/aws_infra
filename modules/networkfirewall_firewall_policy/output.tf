output "networkfirewall_firewall_policy_arn" {
  description = "ARN that identifies the firewall policy"
  value       = element(concat(aws_networkfirewall_firewall_policy.networkfirewall_firewall_policy.*.arn, [""]), 0)
}
output "networkfirewall_firewall_policy_id" {
  description = "ARN that identifies the firewall policy"
  value       = element(concat(aws_networkfirewall_firewall_policy.networkfirewall_firewall_policy.*.id, [""]), 0)
}
output "networkfirewall_firewall_policy_update_token" {
  description = "A string token used when updating a firewall policy"
  value       = element(concat(aws_networkfirewall_firewall_policy.networkfirewall_firewall_policy.*.update_token, [""]), 0)
}
