output "odb_cloud_autonomous_vm_cluster_arn" {
  description = "ARN for the Exadata infrastructure"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.arn, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_autonomous_data_storage_percentage" {
  description = "Progress of the current operation on the Autonomous VM cluster, as a percentage"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.autonomous_data_storage_percentage, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_available_autonomous_data_storage_size_in_tbs" {
  description = "Available data storage space for Autonomous Databases in the Autonomous VM cluster, in TB"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.available_autonomous_data_storage_size_in_tbs, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_available_container_databases" {
  description = "Number of Autonomous CDBs that you can create with the currently available storage"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.available_container_databases, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_available_cpus" {
  description = "Number of CPU cores available for allocation to Autonomous Databases"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.available_cpus, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_compute_model" {
  description = "Compute model of the Autonomous VM cluster: ECPU or OCPU"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.compute_model, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_cpu_core_count" {
  description = "Total number of CPU cores in the Autonomous VM cluster"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.cpu_core_count, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_cpu_percentage" {
  description = "Percentage of total CPU cores currently in use in the Autonomous VM cluster"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.cpu_percentage, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_created_at" {
  description = "Date and time when the Autonomous VM cluster was created"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.created_at, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_data_storage_size_in_gbs" {
  description = "Total data storage allocated to the Autonomous VM cluster, in GB"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.data_storage_size_in_gbs, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_data_storage_size_in_tbs" {
  description = "Total data storage allocated to the Autonomous VM cluster, in TB"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.data_storage_size_in_tbs, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_domain" {
  description = "Domain name of the Autonomous VM cluster"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.domain, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_exadata_storage_in_tbs_lowest_scaled_value" {
  description = "Minimum value to which you can scale down the Exadata storage, in TB"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.exadata_storage_in_tbs_lowest_scaled_value, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_hostname" {
  description = "Hostname of the Autonomous VM cluster"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.hostname, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_id" {
  description = "Unique identifier of autonomous vm cluster"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.id, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_max_acds_lowest_scaled_value" {
  description = "Minimum value to which you can scale down the maximum number of Autonomous CDBs"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.max_acds_lowest_scaled_value, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_memory_size_in_gbs" {
  description = "Total amount of memory allocated to the Autonomous VM cluster, in gigabytes(GB)"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.memory_size_in_gbs, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_node_count" {
  description = "Number of database server nodes in the Autonomous VM cluster"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.node_count, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_non_provisionable_autonomous_container_databases" {
  description = "Number of Autonomous CDBs that can't be provisioned because of resource constraints"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.non_provisionable_autonomous_container_databases, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_oci_resource_anchor_name" {
  description = "Name of the OCI resource anchor associated with this Autonomous VM cluster"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.oci_resource_anchor_name, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_oci_url" {
  description = "URL for accessing the OCI console page for this Autonomous VM cluster"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.oci_url, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_ocid" {
  description = "Oracle Cloud Identifier (OCID) of the Autonomous VM cluster"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.ocid, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_odb_node_storage_size_in_gbs" {
  description = "Local node storage allocated to the Autonomous VM cluster, in gigabytes (GB)"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.odb_node_storage_size_in_gbs, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_percent_progress" {
  description = "Progress of the current operation on the Autonomous VM cluster, as a percentage"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.percent_progress, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_provisionable_autonomous_container_databases" {
  description = "Number of Autonomous CDBs that can be provisioned in the Autonomous VM cluster"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.provisionable_autonomous_container_databases, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_provisioned_autonomous_container_databases" {
  description = "Number of Autonomous CDBs currently provisioned in the Autonomous VM cluster"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.provisioned_autonomous_container_databases, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_provisioned_cpus" {
  description = "Number of CPUs provisioned in the Autonomous VM cluster"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.provisioned_cpus, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_reclaimable_cpus" {
  description = "Number of CPU cores that can be reclaimed from terminated or scaled-down Autonomous Databases"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.reclaimable_cpus, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_reserved_cpus" {
  description = "Number of CPU cores reserved for system operations and redundancy"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.reserved_cpus, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_shape" {
  description = "Shape of the Exadata infrastructure for the Autonomous VM cluster"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.shape, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_status" {
  description = "Status of the Autonomous VM cluster. Possible values include CREATING, AVAILABLE, UPDATING, DELETING, DELETED, FAILED"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.status, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_status_reason" {
  description = "Additional information about the current status of the Autonomous VM cluster"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.status_reason, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_time_database_ssl_certificate_expires" {
  description = "Expiration date and time of the database SSL certificate"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.time_database_ssl_certificate_expires, [""]), 0)
}
output "odb_cloud_autonomous_vm_cluster_time_ords_certificate_expires" {
  description = "Expiration date and time of the ORDS certificate"
  value       = element(concat(aws_odb_cloud_autonomous_vm_cluster.odb_cloud_autonomous_vm_cluster.*.time_ords_certificate_expires, [""]), 0)
}
