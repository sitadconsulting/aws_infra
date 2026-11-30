output "neptune_subnet_group_arn" {
  description = "The ARN of the neptune subnet group"
  value       = element(concat(aws_neptune_subnet_group.neptune_subnet_group.*.arn, [""]), 0)
}
output "neptune_subnet_group_id" {
  description = "The neptune subnet group name"
  value       = element(concat(aws_neptune_subnet_group.neptune_subnet_group.*.id, [""]), 0)
}
