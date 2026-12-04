output "organizations_resource_policy_arn" {
  description = "ARN of the resource policy"
  value       = element(concat(aws_organizations_resource_policy.organizations_resource_policy.*.arn, [""]), 0)
}
output "organizations_resource_policy_id" {
  description = "Unique identifier (ID) of the resource policy"
  value       = element(concat(aws_organizations_resource_policy.organizations_resource_policy.*.id, [""]), 0)
}
