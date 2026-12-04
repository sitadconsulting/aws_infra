resource "aws_odb_cloud_vm_cluster" "odb_cloud_vm_cluster" {
  cloud_exadata_infrastructure_arn = var.odb_cloud_vm_cluster_cloud_exadata_infrastructure_arn
  cloud_exadata_infrastructure_id  = var.odb_cloud_vm_cluster_cloud_exadata_infrastructure_id
  cluster_name                     = var.odb_cloud_vm_cluster_cluster_name
  cpu_core_count                   = var.odb_cloud_vm_cluster_cpu_core_count
  data_storage_size_in_tbs         = var.odb_cloud_vm_cluster_data_storage_size_in_tbs
  db_node_storage_size_in_gbs      = var.odb_cloud_vm_cluster_db_node_storage_size_in_gbs
  db_servers                       = var.odb_cloud_vm_cluster_db_servers
  display_name                     = var.odb_cloud_vm_cluster_display_name
  gi_version                       = var.odb_cloud_vm_cluster_gi_version
  hostname_prefix                  = var.odb_cloud_vm_cluster_hostname_prefix
  is_local_backup_enabled          = var.odb_cloud_vm_cluster_is_local_backup_enabled
  is_sparse_diskgroup_enabled      = var.odb_cloud_vm_cluster_is_sparse_diskgroup_enabled
  license_model                    = var.odb_cloud_vm_cluster_license_model
  memory_size_in_gbs               = var.odb_cloud_vm_cluster_memory_size_in_gbs
  odb_network_arn                  = var.odb_cloud_vm_cluster_odb_network_arn
  odb_network_id                   = var.odb_cloud_vm_cluster_odb_network_id
  scan_listener_port_tcp           = var.odb_cloud_vm_cluster_scan_listener_port_tcp
  ssh_public_keys                  = var.odb_cloud_vm_cluster_ssh_public_keys
  tags                             = var.odb_cloud_vm_cluster_tags
  timezone                         = var.odb_cloud_vm_cluster_timezone
  
  dynamic "data_collection_options" {
    for_each = var.odb_cloud_vm_cluster_data_collection_options
      content {
        is_diagnostics_events_enabled = data_collection_options.value["is_diagnostics_events_enabled"]
        is_health_monitoring_enabled  = data_collection_options.value["is_health_monitoring_enabled"]
        is_incident_logs_enabled      = data_collection_options.value["is_incident_logs_enabled"]
      }
  }
}
