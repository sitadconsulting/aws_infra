output "kendra_index_arn" {
  description = "ARN of the Index"
  value       = element(concat(aws_kendra_index.kendra_index.*.arn, [""]), 0)
}
output "kendra_index_created_at" {
  description = "Unix datetime that the index was created"
  value       = element(concat(aws_kendra_index.kendra_index.*.created_at, [""]), 0)
}
output "kendra_index_error_message" {
  description = "When the Status field value is FAILED, this contains a message that explains why"
  value       = element(concat(aws_kendra_index.kendra_index.*.error_message, [""]), 0)
}
output "kendra_index_id" {
  description = "Identifier of the Index"
  value       = element(concat(aws_kendra_index.kendra_index.*.id, [""]), 0)
}
output "kendra_index_index_statistics" {
  description = "Block that provides information about the number of FAQ questions and answers and the number of text documents indexed"
  value       = element(concat(aws_kendra_index.kendra_index.*.index_statistics, [""]), 0)
}
output "kendra_index_status" {
  description = "Current status of the index. When the value is ACTIVE, the index is ready for use. If the Status field value is FAILED, the error_message field contains a message that explains why"
  value       = element(concat(aws_kendra_index.kendra_index.*.status, [""]), 0)
}
output "kendra_index_updated_at" {
  description = "Unix datetime that the index was last updated"
  value       = element(concat(aws_kendra_index.kendra_index.*.updated_at, [""]), 0)
}
