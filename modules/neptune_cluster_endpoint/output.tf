output "neptune_cluster_endpoint_arn" {
  description = "Neptune Cluster Endpoint ARN"
  value       = element(concat(aws_neptune_cluster_endpoint.neptune_cluster_endpoint.*.arn, [""]), 0)
}
output "neptune_cluster_endpoint_endpoint" {
  description = "The DNS address of the endpoint"
  value       = element(concat(aws_neptune_cluster_endpoint.neptune_cluster_endpoint.*.endpoint, [""]), 0)
}
output "neptune_cluster_endpoint_id" {
  description = "The Neptune Cluster Endpoint Identifier"
  value       = element(concat(aws_neptune_cluster_endpoint.neptune_cluster_endpoint.*.id, [""]), 0)
}
