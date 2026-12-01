output "networkfirewall_resource_policy_id" {
  description = "ARN of the rule group or firewall policy associated with the resource policy"
  value       = element(concat(aws_networkfirewall_resource_policy.networkfirewall_resource_policy.*.id, [""]), 0)
}
