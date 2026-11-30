output "memorydb_acl_arn" {
  description = "ARN of the ACL"
  value       = element(concat(aws_memorydb_acl.memorydb_acl.*.arn, [""]), 0)
}
output "memorydb_acl_id" {
  description = "Same as name"
  value       = element(concat(aws_memorydb_acl.memorydb_acl.*.id, [""]), 0)
}
output "memorydb_acl_minimum_engine_version" {
  description = "Minimum engine version supported by the ACL"
  value       = element(concat(aws_memorydb_acl.memorydb_acl.*.minimum_engine_version, [""]), 0)
}
