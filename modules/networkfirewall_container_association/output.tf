output "networkfirewall_container_association_container_association_arn" {
  description = "ARN of the container association"
  value       = element(concat(aws_networkfirewall_container_association.networkfirewall_container_association.*.container_association_arn, [""]), 0)
}
output "networkfirewall_container_association_resolved_cidr_count" {
  description = "Number of CIDR blocks resolved from the monitored containers for this container association"
  value       = element(concat(aws_networkfirewall_container_association.networkfirewall_container_association.*.resolved_cidr_count, [""]), 0)
}
output "networkfirewall_container_association_update_token" {
  description = "Token used for optimistic locking"
  value       = element(concat(aws_networkfirewall_container_association.networkfirewall_container_association.*.update_token, [""]), 0)
}
