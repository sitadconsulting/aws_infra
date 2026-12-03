output "opensearchserverless_collection_group_arn" {
  description = "ARN of the collection group"
  value       = element(concat(aws_opensearchserverless_collection_group.opensearchserverless_collection_group.*.arn, [""]), 0)
}
output "opensearchserverless_collection_group_created_date" {
  description = "Date the collection group was created"
  value       = element(concat(aws_opensearchserverless_collection_group.opensearchserverless_collection_group.*.created_date, [""]), 0)
}
output "opensearchserverless_collection_group_id" {
  description = "Unique identifier for the collection group"
  value       = element(concat(aws_opensearchserverless_collection_group.opensearchserverless_collection_group.*.id, [""]), 0)
}
