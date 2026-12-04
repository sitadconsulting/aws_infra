output "odb_cloud_vm_cluster_arn" {
  description = "ARN for the cloud vm cluster"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.arn, [""]), 0)
}
output "odb_cloud_vm_cluster_compute_model" {
  description = "Compute model used when the instance is created or cloned — either ECPU or OCPU. ECPU is a virtualized compute unit; OCPU is a physical processor core with hyper-threading"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.compute_model, [""]), 0)
}
output "odb_cloud_vm_cluster_created_at" {
  description = "Timestamp when the VM cluster was created"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.created_at, [""]), 0)
}
output "odb_cloud_vm_cluster_disk_redundancy" {
  description = "Type of redundancy for the VM cluster: NORMAL (2-way) or HIGH (3-way)"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.disk_redundancy, [""]), 0)
}
output "odb_cloud_vm_cluster_domain" {
  description = "Domain name associated with the VM cluster"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.domain, [""]), 0)
}
output "odb_cloud_vm_cluster_gi_version_computed" {
  description = "Complete software version of Oracle Grid Infrastructure (GI)"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.gi_version_computed, [""]), 0)
}
output "odb_cloud_vm_cluster_hostname_prefix_computed" {
  description = "Host name for the VM cluster. Constraints: - Can't be \"localhost\" or \"hostname\". - Can't contain \"-version\". - Maximum length of the combined hostname and domain is 63 characters. - Hostname must be unique within the subnet"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.hostname_prefix_computed, [""]), 0)
}
output "odb_cloud_vm_cluster_id" {
  description = "Unique identifier of vm cluster"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.id, [""]), 0)
}
output "odb_cloud_vm_cluster_iorm_config_cache" {
  description = "Exadata IORM (I/O Resource Manager) configuration cache details for the VM cluster"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.iorm_config_cache, [""]), 0)
}
output "odb_cloud_vm_cluster_last_update_history_entry_id" {
  description = "OCID of the most recent maintenance update history entry"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.last_update_history_entry_id, [""]), 0)
}
output "odb_cloud_vm_cluster_listener_port" {
  description = "Listener port number configured on the VM cluster"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.listener_port, [""]), 0)
}
output "odb_cloud_vm_cluster_node_count" {
  description = "Total number of nodes in the VM cluster"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.node_count, [""]), 0)
}
output "odb_cloud_vm_cluster_oci_resource_anchor_name" {
  description = "Name of the OCI resource anchor associated with the VM cluster"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.oci_resource_anchor_name, [""]), 0)
}
output "odb_cloud_vm_cluster_oci_url" {
  description = "HTTPS link to the VM cluster resource in OCI"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.oci_url, [""]), 0)
}
output "odb_cloud_vm_cluster_ocid" {
  description = "OCID (Oracle Cloud Identifier) of the VM cluster"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.ocid, [""]), 0)
}
output "odb_cloud_vm_cluster_percent_progress" {
  description = "Percentage of progress made on the current operation for the VM cluster"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.percent_progress, [""]), 0)
}
output "odb_cloud_vm_cluster_scan_dns_name" {
  description = "Fully qualified domain name (FQDN) for the SCAN IP addresses associated with the VM cluster"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.scan_dns_name, [""]), 0)
}
output "odb_cloud_vm_cluster_scan_dns_record_id" {
  description = "OCID of the DNS record for the SCAN IPs linked to the VM cluster"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.scan_dns_record_id, [""]), 0)
}
output "odb_cloud_vm_cluster_scan_ip_ids" {
  description = "List of OCIDs for SCAN IP addresses associated with the VM cluster"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.scan_ip_ids, [""]), 0)
}
output "odb_cloud_vm_cluster_shape" {
  description = "Hardware model name of the Exadata infrastructure running the VM cluster"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.shape, [""]), 0)
}
output "odb_cloud_vm_cluster_status" {
  description = "Current lifecycle status of the VM cluster"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.status, [""]), 0)
}
output "odb_cloud_vm_cluster_status_reason" {
  description = "Additional information regarding the current status of the VM cluster"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.status_reason, [""]), 0)
}
output "odb_cloud_vm_cluster_storage_size_in_gbs" {
  description = "Local node storage allocated to the VM cluster, in gigabytes (GB)"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.storage_size_in_gbs, [""]), 0)
}
output "odb_cloud_vm_cluster_system_version" {
  description = "Operating system version of the image chosen for the VM cluster"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.system_version, [""]), 0)
}
output "odb_cloud_vm_cluster_vip_ids" {
  description = "Virtual IP (VIP) addresses assigned to the VM cluster. CRS assigns one VIP per node for failover support"
  value       = element(concat(aws_odb_cloud_vm_cluster.odb_cloud_vm_cluster.*.vip_ids, [""]), 0)
}
