resource "aws_fsx_openzfs_file_system" "fsx_openzfs_file_system" {
  automatic_backup_retention_days   = var.fsx_openzfs_file_system_automatic_backup_retention_days
  backup_id                         = var.fsx_openzfs_file_system_backup_id
  copy_tags_to_backups              = var.fsx_openzfs_file_system_copy_tags_to_backups
  copy_tags_to_volumes              = var.fsx_openzfs_file_system_copy_tags_to_volumes
  daily_automatic_backup_start_time = var.fsx_openzfs_file_system_daily_automatic_backup_start_time
  delete_options                    = var.fsx_openzfs_file_system_delete_options
  deployment_type                   = var.fsx_openzfs_file_system_deployment_type
  endpoint_ip_address_range         = var.fsx_openzfs_file_system_endpoint_ip_address_range
  final_backup_tags                 = var.fsx_openzfs_file_system_final_backup_tags
  kms_key_id                        = var.fsx_openzfs_file_system_kms_key_id
  network_type                      = var.fsx_openzfs_file_system_network_type
  preferred_subnet_id               = var.fsx_openzfs_file_system_preferred_subnet_id
  route_table_ids                   = var.fsx_openzfs_file_system_route_table_ids
  security_group_ids                = var.fsx_openzfs_file_system_security_group_ids
  skip_final_backup                 = var.fsx_openzfs_file_system_skip_final_backup
  storage_capacity                  = var.fsx_openzfs_file_system_storage_capacity
  storage_type                      = var.fsx_openzfs_file_system_storage_type
  subnet_ids                        = var.fsx_openzfs_file_system_subnet_ids
  tags                              = var.fsx_openzfs_file_system_tags
  throughput_capacity               = var.fsx_openzfs_file_system_throughput_capacity
  weekly_maintenance_start_time     = var.fsx_openzfs_file_system_weekly_maintenance_start_time
  
  dynamic "disk_iops_configuration" {
    for_each = var.fsx_openzfs_file_system_disk_iops_configuration
      content {
        iops = disk_iops_configuration.value["iops"]
        mode = disk_iops_configuration.value["mode"]
      }
  }
  dynamic "read_cache_configuration" {
    for_each = var.fsx_openzfs_file_system_read_cache_configuration
      content {
        size        = read_cache_configuration.value["size"]
        sizing_mode = read_cache_configuration.value["sizing_mode"]
      }
  }
  dynamic "root_volume_configuration" {
    for_each = var.fsx_openzfs_file_system_root_volume_configuration
      content {
        copy_tags_to_snapshots = root_volume_configuration.value["copy_tags_to_snapshots"]
        data_compression_type  = root_volume_configuration.value["data_compression_type"]
        read_only              = root_volume_configuration.value["read_only"]
        record_size_kib        = root_volume_configuration.value["record_size_kib"]
        dynamic "nfs_exports" {
          for_each = root_volume_configuration.value.nfs_exports
            content {
              dynamic "client_configurations" {
                for_each = nfs_exports.value.client_configurations
                  content {
                    clients = client_configurations.value["clients"]
                    options = client_configurations.value["options"]
                  }
              }
            }
        }
        dynamic "user_and_group_quotas" {
          for_each = root_volume_configuration.value.user_and_group_quotas
            content {
              id                         = user_and_group_quotas.value["id"]
              storage_capacity_quota_gib = user_and_group_quotas.value["storage_capacity_quota_gib"]
              type                       = user_and_group_quotas.value["type"]
            }
        }
      }
  }
}
