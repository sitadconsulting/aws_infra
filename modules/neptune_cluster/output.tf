output "neptune_cluster_arn" {
  description = "Neptune Cluster ARN"
  value       = element(concat(aws_neptune_cluster.neptune_cluster.*.arn, [""]), 0)
}
output "neptune_cluster_cluster_resource_id" {
  description = "Neptune Cluster Resource ID"
  value       = element(concat(aws_neptune_cluster.neptune_cluster.*.cluster_resource_id, [""]), 0)
}
output "neptune_cluster_cluster_members" {
  description = "List of Neptune Instances that are a part of this cluster"
  value       = element(concat(aws_neptune_cluster.neptune_cluster.*.cluster_members, [""]), 0)
}
output "neptune_cluster_endpoint" {
  description = "DNS address of the Neptune instance"
  value       = element(concat(aws_neptune_cluster.neptune_cluster.*.endpoint, [""]), 0)
}
output "neptune_cluster_hosted_zone_id" {
  description = "Route53 Hosted Zone ID of the endpoint"
  value       = element(concat(aws_neptune_cluster.neptune_cluster.*.hosted_zone_id, [""]), 0)
}
output "neptune_cluster_id" {
  description = "Neptune Cluster Identifier"
  value       = element(concat(aws_neptune_cluster.neptune_cluster.*.id, [""]), 0)
}
output "neptune_cluster_reader_endpoint" {
  description = "Read-only endpoint for the Neptune cluster, automatically load-balanced across replicas"
  value       = element(concat(aws_neptune_cluster.neptune_cluster.*.reader_endpoint, [""]), 0)
}
output "neptune_cluster_status" {
  description = "Neptune instance status"
  value       = element(concat(aws_neptune_cluster.neptune_cluster.*.status, [""]), 0)
}
