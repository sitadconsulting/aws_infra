output "neptune_cluster_instance_address" {
  description = "The hostname of the instance. See also endpoint and port"
  value       = element(concat(aws_neptune_cluster_instance.neptune_cluster_instance.*.address, [""]), 0)
}
output "neptune_cluster_instance_arn" {
  description = "ARN of neptune instance"
  value       = element(concat(aws_neptune_cluster_instance.neptune_cluster_instance.*.arn, [""]), 0)
}
output "neptune_cluster_instance_dbi_resource_id" {
  description = "The region-unique, immutable identifier for the neptune instance"
  value       = element(concat(aws_neptune_cluster_instance.neptune_cluster_instance.*.dbi_resource_id, [""]), 0)
}
output "neptune_cluster_instance_endpoint" {
  description = "The connection endpoint in address:port format"
  value       = element(concat(aws_neptune_cluster_instance.neptune_cluster_instance.*.endpoint, [""]), 0)
}
output "neptune_cluster_instance_id" {
  description = "The Instance identifier"
  value       = element(concat(aws_neptune_cluster_instance.neptune_cluster_instance.*.id, [""]), 0)
}
output "neptune_cluster_instance_kms_key_arn" {
  description = "The ARN for the KMS encryption key if one is set to the neptune cluster"
  value       = element(concat(aws_neptune_cluster_instance.neptune_cluster_instance.*.kms_key_arn, [""]), 0)
}
output "neptune_cluster_instance_storage_encrypted" {
  description = "Specifies whether the neptune cluster is encrypted"
  value       = element(concat(aws_neptune_cluster_instance.neptune_cluster_instance.*.storage_encrypted, [""]), 0)
}
output "neptune_cluster_instance_storage_type" {
  description = "Storage type associated with the cluster standard/iopt1"
  value       = element(concat(aws_neptune_cluster_instance.neptune_cluster_instance.*.storage_type, [""]), 0)
}
output "neptune_cluster_instance_writer" {
  description = "Boolean indicating if this instance is writable. False indicates this instance is a read replica"
  value       = element(concat(aws_neptune_cluster_instance.neptune_cluster_instance.*.writer, [""]), 0)
}
