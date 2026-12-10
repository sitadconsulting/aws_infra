output "fsx_windows_file_system_arn" {
  description = "ARN of the file system"
  value       = element(concat(aws_fsx_windows_file_system.fsx_windows_file_system.*.arn, [""]), 0)
}
output "fsx_windows_file_system_dns_name" {
  description = "DNS name for the file system, e.g., fs-12345678.corp.example.com (domain name matching the Active Directory domain name)"
  value       = element(concat(aws_fsx_windows_file_system.fsx_windows_file_system.*.dns_name, [""]), 0)
}
output "fsx_windows_file_system_id" {
  description = "Identifier of the file system (e.g. fs-12345678)"
  value       = element(concat(aws_fsx_windows_file_system.fsx_windows_file_system.*.id, [""]), 0)
}
output "fsx_windows_file_system_network_interface_ids" {
  description = "Set of Elastic Network Interface identifiers from which the file system is accessible"
  value       = element(concat(aws_fsx_windows_file_system.fsx_windows_file_system.*.network_interface_ids, [""]), 0)
}
output "fsx_windows_file_system_owner_id" {
  description = "AWS account identifier that created the file system"
  value       = element(concat(aws_fsx_windows_file_system.fsx_windows_file_system.*.owner_id, [""]), 0)
}
output "fsx_windows_file_system_preferred_file_server_ip" {
  description = "IP address of the primary, or preferred, file server"
  value       = element(concat(aws_fsx_windows_file_system.fsx_windows_file_system.*.preferred_file_server_ip, [""]), 0)
}
output "fsx_windows_file_system_remote_administration_endpoint" {
  description = "For MULTI_AZ_1 deployment types, use this endpoint when performing administrative tasks on the file system using Amazon FSx Remote PowerShell. For SINGLE_AZ_1 deployment types, this is the DNS name of the file system"
  value       = element(concat(aws_fsx_windows_file_system.fsx_windows_file_system.*.remote_administration_endpoint, [""]), 0)
}
output "fsx_windows_file_system_vpc_id" {
  description = "Identifier of the VPC for the file system"
  value       = element(concat(aws_fsx_windows_file_system.fsx_windows_file_system.*.vpc_id, [""]), 0)
}
