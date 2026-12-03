resource "aws_odb_cloud_autonomous_vm_cluster" "odb_cloud_autonomous_vm_cluster" {
  autonomous_data_storage_size_in_tbs   = var.odb_cloud_autonomous_vm_cluster_autonomous_data_storage_size_in_tbs
  cloud_exadata_infrastructure_arn      = var.odb_cloud_autonomous_vm_cluster_cloud_exadata_infrastructure_arn
  cloud_exadata_infrastructure_id       = var.odb_cloud_autonomous_vm_cluster_cloud_exadata_infrastructure_id
  cpu_core_count_per_node               = var.odb_cloud_autonomous_vm_cluster_cpu_core_count_per_node
  db_servers                            = var.odb_cloud_autonomous_vm_cluster_db_servers
  description                           = var.odb_cloud_autonomous_vm_cluster_description
  display_name                          = var.odb_cloud_autonomous_vm_cluster_display_name
  is_mtls_enabled_vm_cluster            = var.odb_cloud_autonomous_vm_cluster_is_mtls_enabled_vm_cluster
  license_model                         = var.odb_cloud_autonomous_vm_cluster_license_model
  memory_per_oracle_compute_unit_in_gbs = var.odb_cloud_autonomous_vm_cluster_memory_per_oracle_compute_unit_in_gbs
  odb_network_arn                       = var.odb_cloud_autonomous_vm_cluster_odb_network_arn
  odb_network_id                        = var.odb_cloud_autonomous_vm_cluster_odb_network_id
  scan_listener_port_non_tls            = var.odb_cloud_autonomous_vm_cluster_scan_listener_port_non_tls
  scan_listener_port_tls                = var.odb_cloud_autonomous_vm_cluster_scan_listener_port_tls
  tags                                  = var.odb_cloud_autonomous_vm_cluster_tags
  time_zone                             = var.odb_cloud_autonomous_vm_cluster_time_zone
  total_container_databases             = var.odb_cloud_autonomous_vm_cluster_total_container_databases

  dynamic "maintenance_window" {
    for_each = var.odb_cloud_autonomous_vm_cluster_maintenance_window
      content {
        hours_of_day       = maintenance_window.value["hours_of_day"]
        lead_time_in_weeks = maintenance_window.value["lead_time_in_weeks"]
        preference         = maintenance_window.value["preference"]
        weeks_of_month     = maintenance_window.value["weeks_of_month"]
        dynamic "days_of_week" {
          for_each = maintenance_window.value.days_of_week
            content {
              name = days_of_week.value["name"]
            }
        }
        dynamic "months" {
          for_each = maintenance_window.value.months
            content {
              name = months.value["name"]
            }
        }
      }
  }
}
