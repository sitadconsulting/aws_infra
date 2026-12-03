output "odb_cloud_exadata_infrastructure_activated_storage_count" {
  description = "Number of storage servers requested for the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.activated_storage_count, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_additional_storage_count" {
  description = "Number of storage servers requested for the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.additional_storage_count, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_arn" {
  description = "ARN of the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.arn, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_available_storage_size_in_gbs" {
  description = "Amount of available storage, in gigabytes (GB), for the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.available_storage_size_in_gbs, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_compute_model" {
  description = "OCI model compute model used when you create or clone an instance: ECPU or OCPU"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.compute_model, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_cpu_count" {
  description = "Total number of CPU cores that are allocated to the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.cpu_count, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_created_at" {
  description = "Time when the Exadata infrastructure was created"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.created_at, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_data_storage_size_in_tbs" {
  description = "Size of the Exadata infrastructure's data disk group, in terabytes (TB)"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.data_storage_size_in_tbs, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_db_node_storage_size_in_gbs" {
  description = "Size of the Exadata infrastructure's local node storage, in gigabytes (GB)"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.db_node_storage_size_in_gbs, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_db_server_version" {
  description = "Software version of the database servers (dom0) in the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.db_server_version, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_id" {
  description = "Unique identifier for the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.id, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_last_maintenance_run_id" {
  description = "Oracle Cloud Identifier (OCID) of the last maintenance run for the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.last_maintenance_run_id, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_max_cpu_count" {
  description = "Total number of CPU cores available on the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.max_cpu_count, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_max_data_storage_in_tbs" {
  description = "Total amount of data disk group storage, in terabytes (TB), that's available on the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.max_data_storage_in_tbs, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_max_db_node_storage_size_in_gbs" {
  description = "Total amount of local node storage, in gigabytes (GB), that's available on the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.max_db_node_storage_size_in_gbs, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_max_memory_in_gbs" {
  description = "Total amount of memory in gigabytes (GB) available on the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.max_memory_in_gbs, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_memory_size_in_gbs" {
  description = "Amount of memory, in gigabytes (GB), that's allocated on the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.memory_size_in_gbs, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_monthly_db_server_version" {
  description = "Monthly software version of the database servers in the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.monthly_db_server_version, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_monthly_storage_server_version" {
  description = "Monthly software version of the storage servers installed on the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.monthly_storage_server_version, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_next_maintenance_run_id" {
  description = "OCID of the next maintenance run for the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.next_maintenance_run_id, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_oci_resource_anchor_name" {
  description = "Name of the OCI resource anchor for the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.oci_resource_anchor_name, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_oci_url" {
  description = "HTTPS link to the Exadata infrastructure in OCI"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.oci_url, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_ocid" {
  description = "OCID of the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.ocid, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_percent_progress" {
  description = "Amount of progress made on the current operation on the Exadata infrastructure, expressed as a percentage"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.percent_progress, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_status" {
  description = "Current status of the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.status, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_status_reason" {
  description = "Additional information about the status of the Exadata"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.status_reason, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_storage_server_version" {
  description = "Software version of the storage servers on the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.storage_server_version, [""]), 0)
}
output "odb_cloud_exadata_infrastructure_total_storage_size_in_gbs" {
  description = "Total amount of storage, in gigabytes (GB), on the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_exadata_infrastructure.odb_cloud_exadata_infrastructure.*.total_storage_size_in_gbs, [""]), 0)
}
