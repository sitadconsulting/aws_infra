output "networksecuritymanager_rule_arn" {
  description = "ARN of the rule"
  value       = element(concat(aws_networksecuritymanager_rule.networksecuritymanager_rule.*.arn, [""]), 0)
}
