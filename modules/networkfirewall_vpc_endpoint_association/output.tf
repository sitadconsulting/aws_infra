output "networkfirewall_vpc_endpoint_association_vpc_endpoint_association_arn" {
  description = "ARN of the VPC Endpoint Association"
  value       = element(concat(aws_networkfirewall_vpc_endpoint_association.networkfirewall_vpc_endpoint_association.*.vpc_endpoint_association_arn, [""]), 0)
}
output "networkfirewall_vpc_endpoint_association_vpc_endpoint_association_id" {
  description = "The unique identifier of the VPC endpoint association"
  value       = element(concat(aws_networkfirewall_vpc_endpoint_association.networkfirewall_vpc_endpoint_association.*.vpc_endpoint_association_id, [""]), 0)
}
output "networkfirewall_vpc_endpoint_association_vpc_endpoint_association_status" {
  description = "Nested list of information about the current status of the VPC Endpoint Association"
  value       = element(concat(aws_networkfirewall_vpc_endpoint_association.networkfirewall_vpc_endpoint_association.*.vpc_endpoint_association_status, [""]), 0)
}
