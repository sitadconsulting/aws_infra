output "fsx_ontap_file_system_arn" {
  description = "ARN of the file system"
  value       = element(concat(aws_fsx_ontap_file_system.fsx_ontap_file_system.*.arn, [""]), 0)
}
output "fsx_ontap_file_system_dns_name" {
  description = "DNS name for the file system"
  value       = element(concat(aws_fsx_ontap_file_system.fsx_ontap_file_system.*.dns_name, [""]), 0)
}
output "fsx_ontap_file_system_endpoints" {
  description = "Endpoints that are used to access data or to manage the file system using the NetApp ONTAP CLI, REST API, or NetApp SnapMirror"
  value       = element(concat(aws_fsx_ontap_file_system.fsx_ontap_file_system.*.endpoints, [""]), 0)
}
output "fsx_ontap_file_system_id" {
  description = "Identifier of the file system, e.g., fs-12345678"
  value       = element(concat(aws_fsx_ontap_file_system.fsx_ontap_file_system.*.id, [""]), 0)
}
output "fsx_ontap_file_system_network_interface_ids" {
  description = "Set of Elastic Network Interface identifiers from which the file system is accessible The first network interface returned is the primary network interface"
  value       = element(concat(aws_fsx_ontap_file_system.fsx_ontap_file_system.*.network_interface_ids, [""]), 0)
}
output "fsx_ontap_file_system_owner_id" {
  description = "AWS account identifier that created the file system"
  value       = element(concat(aws_fsx_ontap_file_system.fsx_ontap_file_system.*.owner_id, [""]), 0)
}
output "fsx_ontap_file_system_vpc_id" {
  description = "Identifier of the VPC for the file system"
  value       = element(concat(aws_fsx_ontap_file_system.fsx_ontap_file_system.*.vpc_id, [""]), 0)
}
