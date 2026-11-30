output "memorydb_user_arn" {
  description = "ARN of the user"
  value       = element(concat(aws_memorydb_user.memorydb_user.*.arn, [""]), 0)
}
output "memorydb_user_authentication_mode_password_count" {
  description = "Number of passwords belonging to the user if type is set to password"
  value       = element(concat(aws_memorydb_user.memorydb_user.authentication_mode[0].*.password_count, [""]), 0)
}
output "memorydb_user_id" {
  description = "Same as user_name"
  value       = element(concat(aws_memorydb_user.memorydb_user.*.id, [""]), 0)
}
output "memorydb_user_minimum_engine_version" {
  description = "Minimum engine version supported for the user"
  value       = element(concat(aws_memorydb_user.memorydb_user.*.minimum_engine_version, [""]), 0)
}
