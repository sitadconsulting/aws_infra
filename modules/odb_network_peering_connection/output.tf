output "odb_network_peering_connection_arn" {
  description = "ARN of the ODB network peering connection"
  value       = element(concat(aws_odb_network_peering_connection.odb_network_peering_connection.*.arn, [""]), 0)
}
output "odb_network_peering_connection_created_at" {
  description = "Created time of the ODB network peering connection"
  value       = element(concat(aws_odb_network_peering_connection.odb_network_peering_connection.*.created_at, [""]), 0)
}
output "odb_network_peering_connection_id" {
  description = "Unique identifier of odb network peering connection"
  value       = element(concat(aws_odb_network_peering_connection.odb_network_peering_connection.*.id, [""]), 0)
}
output "odb_network_peering_connection_odb_peering_connection_type" {
  description = "Type of the ODB peering connection"
  value       = element(concat(aws_odb_network_peering_connection.odb_network_peering_connection.*.odb_peering_connection_type, [""]), 0)
}
output "odb_network_peering_connection_peer_network_arn" {
  description = "ARN of the peer network peering connection"
  value       = element(concat(aws_odb_network_peering_connection.odb_network_peering_connection.*.peer_network_arn, [""]), 0)
}
output "odb_network_peering_connection_percent_progress" {
  description = "Progress of the ODB network peering connection"
  value       = element(concat(aws_odb_network_peering_connection.odb_network_peering_connection.*.percent_progress, [""]), 0)
}
output "odb_network_peering_connection_status" {
  description = "Status of the ODB network peering connection"
  value       = element(concat(aws_odb_network_peering_connection.odb_network_peering_connection.*.status, [""]), 0)
}
output "odb_network_peering_connection_status_reason" {
  description = "Reason for the current status of the ODB peering connection"
  value       = element(concat(aws_odb_network_peering_connection.odb_network_peering_connection.*.status_reason, [""]), 0)
}
