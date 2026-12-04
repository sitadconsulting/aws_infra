output "odb_network_arn" {
  description = "ARN of the odb network resource"
  value       = element(concat(aws_odb_network.odb_network.*.arn, [""]), 0)
}
output "odb_network_created_at" {
  description = "Date and time when the ODB network was created"
  value       = element(concat(aws_odb_network.odb_network.*.created_at, [""]), 0)
}
output "odb_network_ec2_placement_group_ids" {
  description = "List of EC2 placement group IDs associated with the ODB network"
  value       = element(concat(aws_odb_network.odb_network.*.ec2_placement_group_ids, [""]), 0)
}
output "odb_network_id" {
  description = "Unique identifier of the odb network resource"
  value       = element(concat(aws_odb_network.odb_network.*.id, [""]), 0)
}
output "odb_network_managed_services" {
  description = "Managed services configuration for the ODB network"
  value       = element(concat(aws_odb_network.odb_network.*.managed_services, [""]), 0)
}
output "odb_network_oci_dns_forwarding_configs" {
  description = "DNS resolver endpoints in OCI for forwarding DNS queries for the ociPrivateZone domain"
  value       = element(concat(aws_odb_network.odb_network.*.oci_dns_forwarding_configs, [""]), 0)
}
output "odb_network_oci_network_anchor_id" {
  description = "Unique identifier of the OCI network anchor for the ODB network"
  value       = element(concat(aws_odb_network.odb_network.*.oci_network_anchor_id, [""]), 0)
}
output "odb_network_oci_network_anchor_url" {
  description = "URL of the OCI network anchor for the ODB network"
  value       = element(concat(aws_odb_network.odb_network.*.oci_network_anchor_url, [""]), 0)
}
output "odb_network_oci_resource_anchor_name" {
  description = "Name of the OCI resource anchor for the ODB network"
  value       = element(concat(aws_odb_network.odb_network.*.oci_resource_anchor_name, [""]), 0)
}
output "odb_network_oci_vcn_id" {
  description = "Unique identifier Oracle Cloud ID (OCID) of the OCI VCN for the ODB network"
  value       = element(concat(aws_odb_network.odb_network.*.oci_vcn_id, [""]), 0)
}
output "odb_network_oci_vcn_url" {
  description = "URL of the OCI VCN for the ODB network"
  value       = element(concat(aws_odb_network.odb_network.*.oci_vcn_url, [""]), 0)
}
output "odb_network_peered_cidrs" {
  description = "List of CIDR ranges from the peered VPC that are allowed access to the ODB network"
  value       = element(concat(aws_odb_network.odb_network.*.peered_cidrs, [""]), 0)
}
output "odb_network_percent_progress" {
  description = "Amount of progress made on the current operation on the ODB network, expressed as a percentage"
  value       = element(concat(aws_odb_network.odb_network.*.percent_progress, [""]), 0)
}
output "odb_network_status" {
  description = "Status of the network resource"
  value       = element(concat(aws_odb_network.odb_network.*.status, [""]), 0)
}
output "odb_network_status_reason" {
  description = "Additional information about the current status of the ODB network"
  value       = element(concat(aws_odb_network.odb_network.*.status_reason, [""]), 0)
}
