output "networksecuritymanager_policy_arn" {
  description = "ARN of the policy"
  value       = element(concat(aws_networksecuritymanager_policy.networksecuritymanager_policy.*.arn, [""]), 0)
}
