output "networksecuritymanager_scope_arn" {
  description = "ARN of the scope"
  value       = element(concat(aws_networksecuritymanager_scope.networksecuritymanager_scope.*.arn, [""]), 0)
}
