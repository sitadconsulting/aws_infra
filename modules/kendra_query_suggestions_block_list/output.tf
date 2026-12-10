output "kendra_query_suggestions_block_list_arn" {
  description = "ARN of the block list"
  value       = element(concat(aws_kendra_query_suggestions_block_list.kendra_query_suggestions_block_list.*.arn, [""]), 0)
}
output "kendra_query_suggestions_block_list_query_suggestions_block_list_id" {
  description = "Unique identifier of the block list"
  value       = element(concat(aws_kendra_query_suggestions_block_list.kendra_query_suggestions_block_list.*.query_suggestions_block_list_id, [""]), 0)
}
output "kendra_query_suggestions_block_list_status" {
  description = "Current status of the block list"
  value       = element(concat(aws_kendra_query_suggestions_block_list.kendra_query_suggestions_block_list.*.status, [""]), 0)
}
