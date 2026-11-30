output "memorydb_parameter_group_arn" {
  description = "ARN of the parameter group"
  value       = element(concat(aws_memorydb_parameter_group.memorydb_parameter_group.*.arn, [""]), 0)
}
output "memorydb_parameter_group_id" {
  description = "Same as name"
  value       = element(concat(aws_memorydb_parameter_group.memorydb_parameter_group.*.id, [""]), 0)
}
