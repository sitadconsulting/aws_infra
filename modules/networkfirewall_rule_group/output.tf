output "networkfirewall_rule_group_arn" {
  description = "ARN that identifies the rule group"
  value       = element(concat(aws_networkfirewall_rule_group.networkfirewall_rule_group.*.arn, [""]), 0)
}
output "networkfirewall_rule_group_id" {
  description = "ARN that identifies the rule group"
  value       = element(concat(aws_networkfirewall_rule_group.networkfirewall_rule_group.*.id, [""]), 0)
}
output "networkfirewall_rule_group_update_token" {
  description = "A string token used when updating the rule group"
  value       = element(concat(aws_networkfirewall_rule_group.networkfirewall_rule_group.*.update_token, [""]), 0)
}
