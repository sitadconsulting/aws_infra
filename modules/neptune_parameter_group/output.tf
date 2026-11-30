output "neptune_parameter_group_arn" {
  description = "Neptune parameter group ARN"
  value       = element(concat(aws_neptune_parameter_group.neptune_parameter_group.*.arn, [""]), 0)
}
output "neptune_parameter_group_id" {
  description = "The Neptune parameter group name"
  value       = element(concat(aws_neptune_parameter_group.neptune_parameter_group.*.id, [""]), 0)
}
