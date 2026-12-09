resource "aws_fsx_ontap_file_system" "fsx_ontap_file_system" {
  automatic_backup_retention_days   = var.fsx_ontap_file_system_automatic_backup_retention_days
  daily_automatic_backup_start_time = var.fsx_ontap_file_system_daily_automatic_backup_start_time
  deployment_type                   = var.fsx_ontap_file_system_deployment_type
  endpoint_ip_address_range         = var.fsx_ontap_file_system_endpoint_ip_address_range
  fsx_admin_password                = var.fsx_ontap_file_system_fsx_admin_password
  ha_pairs                          = var.fsx_ontap_file_system_ha_pairs
  kms_key_id                        = var.fsx_ontap_file_system_kms_key_id
  network_type                      = var.fsx_ontap_file_system_network_type
  preferred_subnet_id               = var.fsx_ontap_file_system_preferred_subnet_id
  route_table_ids                   = var.fsx_ontap_file_system_route_table_ids
  security_group_ids                = var.fsx_ontap_file_system_security_group_ids
  storage_capacity                  = var.fsx_ontap_file_system_storage_capacity
  storage_type                      = var.fsx_ontap_file_system_storage_type
  subnet_ids                        = var.fsx_ontap_file_system_subnet_ids
  tags                              = var.fsx_ontap_file_system_tags
  throughput_capacity               = var.fsx_ontap_file_system_throughput_capacity
  throughput_capacity_per_ha_pair   = var.fsx_ontap_file_system_throughput_capacity_per_ha_pair
  weekly_maintenance_start_time     = var.fsx_ontap_file_system_weekly_maintenance_start_time
  
  dynamic "disk_iops_configuration" {
    for_each = var.fsx_ontap_file_system_disk_iops_configuration
      content {
        iops = disk_iops_configuration.value["iops"]
        mode = disk_iops_configuration.value["mode"]
      }
  }

}
