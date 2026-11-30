output "neptune_cluster_parameter_group_arn" {
  description = "The ARN of the neptune cluster parameter group"
  value       = element(concat(aws_neptune_cluster_parameter_group.neptune_cluster_parameter_group.*.arn, [""]), 0)
}
output "neptune_cluster_parameter_group_id" {
  description = "The neptune cluster parameter group name"
  value       = element(concat(aws_neptune_cluster_parameter_group.neptune_cluster_parameter_group.*.id, [""]), 0)
}
