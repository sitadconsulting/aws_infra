output "memorydb_subnet_group_arn" {
  description = "ARN of the subnet group"
  value       = element(concat(aws_memorydb_subnet_group.memorydb_subnet_group.*.arn, [""]), 0)
}
output "memorydb_subnet_group_id" {
  description = "Name of the subnet group"
  value       = element(concat(aws_memorydb_subnet_group.memorydb_subnet_group.*.id, [""]), 0)
}
output "memorydb_subnet_group_vpc_id" {
  description = "VPC in which the subnet group exists"
  value       = element(concat(aws_memorydb_subnet_group.memorydb_subnet_group.*.vpc_id, [""]), 0)
}
