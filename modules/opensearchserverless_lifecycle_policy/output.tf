output "opensearchserverless_lifecycle_policy_policy_version" {
  description = "Version of the policy"
  value       = element(concat(aws_opensearchserverless_lifecycle_policy.opensearchserverless_lifecycle_policy.*.policy_version, [""]), 0)
}
