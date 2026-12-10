resource "aws_fsx_windows_file_system" "fsx_windows_file_system" {
  active_directory_id               = var.fsx_windows_file_system_active_directory_id
  aliases                           = var.fsx_windows_file_system_aliases
  automatic_backup_retention_days   = var.fsx_windows_file_system_automatic_backup_retention_days
  backup_id                         = var.fsx_windows_file_system_backup_id
  copy_tags_to_backups              = var.fsx_windows_file_system_copy_tags_to_backups
  daily_automatic_backup_start_time = var.fsx_windows_file_system_daily_automatic_backup_start_time
  deployment_type                   = var.fsx_windows_file_system_deployment_type
  final_backup_tags                 = var.fsx_windows_file_system_final_backup_tags
  kms_key_id                        = var.fsx_windows_file_system_kms_key_id
  network_type                      = var.fsx_windows_file_system_network_type
  preferred_subnet_id               = var.fsx_windows_file_system_preferred_subnet_id
  security_group_ids                = var.fsx_windows_file_system_security_group_ids
  skip_final_backup                 = var.fsx_windows_file_system_skip_final_backup
  storage_capacity                  = var.fsx_windows_file_system_storage_capacity
  storage_type                      = var.fsx_windows_file_system_storage_type
  subnet_ids                        = var.fsx_windows_file_system_subnet_ids
  tags                              = var.fsx_windows_file_system_tags
  throughput_capacity               = var.fsx_windows_file_system_throughput_capacity
  weekly_maintenance_start_time     = var.fsx_windows_file_system_weekly_maintenance_start_time

  dynamic "audit_log_configuration" {
    for_each = var.fsx_windows_file_system_audit_log_configuration
      content {
        audit_log_destination             = audit_log_configuration.value["audit_log_destination"] 
        file_access_audit_log_level       = audit_log_configuration.value["file_access_audit_log_level"]
        file_share_access_audit_log_level = audit_log_configuration.value["file_share_access_audit_log_level"]
      }
  }
  dynamic "disk_iops_configuration" {
    for_each = var.fsx_windows_file_system_disk_iops_configuration
      content {
        iops = disk_iops_configuration.value["iops"]
        mode = disk_iops_configuration.value["mode"]
      }
  }
  dynamic "self_managed_active_directory" {
    for_each = var.fsx_windows_file_system_self_managed_active_directory
      content {
        dns_ips                                = self_managed_active_directory.value["dns_ips"]
        domain_join_service_account_secret     = self_managed_active_directory.value["domain_join_service_account_secret"]
        domain_name                            = self_managed_active_directory.value["domain_name"]
        file_system_administrators_group       = self_managed_active_directory.value["file_system_administrators_group"]
        organizational_unit_distinguished_name = self_managed_active_directory.value["organizational_unit_distinguished_name"]  
        password                               = self_managed_active_directory.value["password"]
        password_wo                            = self_managed_active_directory.value["password_wo"]
        password_wo_version                    = self_managed_active_directory.value["password_wo_version"]
        username                               = self_managed_active_directory.value["username"]
      }
  }
}
