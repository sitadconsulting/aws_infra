output "organizations_policy_arn" {
  description = "ARN of the policy"
  value       = element(concat(aws_organizations_policy.organizations_policy.*.arn, [""]), 0)
}
output "organizations_policy_id" {
  description = "Unique identifier (ID) of the policy"
  value       = element(concat(aws_organizations_policy.organizations_policy.*.id, [""]), 0)
}
