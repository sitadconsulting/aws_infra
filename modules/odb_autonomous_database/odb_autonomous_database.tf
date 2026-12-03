resource "aws_odb_autonomous_database" "odb_autonomous_database" {
  admin_password                              = var.odb_autonomous_database_admin_password
  admin_password_wo                           = var.odb_autonomous_database_admin_password_wo
  admin_password_wo_version                   = var.odb_autonomous_database_admin_password_wo_version
  allowlisted_ips                             = var.odb_autonomous_database_allowlisted_ips
  auto_refresh_frequency_in_seconds           = var.odb_autonomous_database_auto_refresh_frequency_in_seconds
  auto_refresh_point_lag_in_seconds           = var.odb_autonomous_database_auto_refresh_point_lag_in_seconds
  autonomous_maintenance_schedule_type        = var.odb_autonomous_database_autonomous_maintenance_schedule_type  
  backup_retention_period_in_days             = var.odb_autonomous_database_backup_retention_period_in_days
  byol_compute_count_limit                    = var.odb_autonomous_database_byol_compute_count_limit
  character_set                               = var.odb_autonomous_database_character_set
  compute_count                               = var.odb_autonomous_database_compute_count
  cpu_core_count                              = var.odb_autonomous_database_cpu_core_count
  data_storage_size_in_gbs                    = var.odb_autonomous_database_data_storage_size_in_gbs
  data_storage_size_in_tbs                    = var.odb_autonomous_database_data_storage_size_in_tbs
  database_edition                            = var.odb_autonomous_database_database_edition
  db_name                                     = var.odb_autonomous_database_db_name
  db_version                                  = var.odb_autonomous_database_db_version
  db_workload                                 = var.odb_autonomous_database_db_workload
  display_name                                = var.odb_autonomous_database_display_name
  encryption_key_provider                     = var.odb_autonomous_database_encryption_key_provider
  is_auto_scaling_enabled                     = var.odb_autonomous_database_is_auto_scaling_enabled
  is_auto_scaling_for_storage_enabled         = var.odb_autonomous_database_is_auto_scaling_for_storage_enabled
  is_backup_retention_locked                  = var.odb_autonomous_database_is_backup_retention_locked
  is_local_data_guard_enabled                 = var.odb_autonomous_database_is_local_data_guard_enabled
  is_mtls_connection_required                 = var.odb_autonomous_database_is_mtls_connection_required
  is_refreshable_clone                        = var.odb_autonomous_database_is_refreshable_clone
  kms_key_id                                  = var.odb_autonomous_database_kms_key_id
  license_model                               = var.odb_autonomous_database_license_model
  local_adg_auto_failover_max_data_loss_limit = var.odb_autonomous_database_local_adg_auto_failover_max_data_loss_limit
  ncharacter_set                              = var.odb_autonomous_database_ncharacter_set
  odb_network_id                              = var.odb_autonomous_database_odb_network_id
  open_mode                                   = var.odb_autonomous_database_open_mode
  permission_level                            = var.odb_autonomous_database_permission_level
  private_endpoint_ip                         = var.odb_autonomous_database_private_endpoint_ip
  private_endpoint_label                      = var.odb_autonomous_database_private_endpoint_label
  refreshable_mode                            = var.odb_autonomous_database_refreshable_mode
  resource_pool_leader_id                     = var.odb_autonomous_database_resource_pool_leader_id
  source                                      = var.odb_autonomous_database_source
  standby_allowlisted_ips                     = var.odb_autonomous_database_standby_allowlisted_ips
  standby_allowlisted_ips_source              = var.odb_autonomous_database_standby_allowlisted_ips_source
  tags                                        = var.odb_autonomous_database_tags
  time_of_auto_refresh_start                  = var.odb_autonomous_database_time_of_auto_refresh_start
  
  dynamic "admin_password_source" {
    for_each = var.odb_autonomous_database_admin_password_source
      content {
        dynamic "customer_managed_aws_secret" {
          for_each = admin_password_source.value.customer_managed_aws_secret
            content {
              external_id_type = customer_managed_aws_secret.value["external_id_type"]
              iam_role_arn     = customer_managed_aws_secret.value["iam_role_arn"]
              secret_arn       = customer_managed_aws_secret.value["secret_arn"]
            }
        }
      }
  }
  dynamic "customer_contacts_to_send_to_oci" {
    for_each = var.odb_autonomous_database_customer_contacts_to_send_to_oci
      content {
        email = customer_contacts_to_send_to_oci.value["email"]
      }
  }
  dynamic "db_tools_details" {
    for_each = var.odb_autonomous_database_db_tools_details
      content {
        compute_count            = db_tools_details.value["compute_count"]
        is_enabled               = db_tools_details.value["is_enabled"]
        max_idle_time_in_minutes = db_tools_details.value["max_idle_time_in_minutes"]
        name                     = db_tools_details.value["name"]
      }
  }
  dynamic "long_term_backup_schedule" {
    for_each = var.odb_autonomous_database_long_term_backup_schedule
      content {
        is_disabled              = long_term_backup_schedule.value["is_disabled"]
        repeat_cadence           = long_term_backup_schedule.value["repeat_cadence"]
        retention_period_in_days = long_term_backup_schedule.value["retention_period_in_days"]
        time_of_backup           = long_term_backup_schedule.value["time_of_backup"]
      }
  }
  dynamic "resource_pool_summary" {
    for_each = var.odb_autonomous_database_resource_pool_summary
      content {
        is_disabled              = resource_pool_summary.value["is_disabled"]
        pool_size                = resource_pool_summary.value["pool_size"]
        pool_storage_size_in_tbs = resource_pool_summary.value["pool_storage_size_in_tbs"] 
      }
  }
  dynamic "scheduled_operations" {
    for_each = var.odb_autonomous_database_scheduled_operations
      content {
        day_of_week          = scheduled_operations.value["day_of_week"]
        scheduled_start_time = scheduled_operations.value["scheduled_start_time"]
        scheduled_stop_time  = scheduled_operations.value["scheduled_stop_time"]
      }
  }
  dynamic "source_configuration" {
    for_each = var.odb_autonomous_database_source_configuration
      content {
        dynamic "clone_to_refreshable" {
          for_each = source_configuration.value.clone_to_refreshable
            content {
              auto_refresh_frequency_in_seconds = clone_to_refreshable.value["auto_refresh_frequency_in_seconds"]
              auto_refresh_point_lag_in_seconds = clone_to_refreshable.value["auto_refresh_point_lag_in_seconds"]
              clone_type                        = clone_to_refreshable.value["clone_type"]
              open_mode                         = clone_to_refreshable.value["open_mode"]
              refreshable_mode                  = clone_to_refreshable.value["refreshable_mode"]
              source_autonomous_database_id     = clone_to_refreshable.value["source_autonomous_database_id"] 
              time_of_auto_refresh_start        = clone_to_refreshable.value["time_of_auto_refresh_start"]
            }
        }
        dynamic "cross_region_data_guard" {
          for_each = source_configuration.value.cross_region_data_guard
            content {
              source_autonomous_database_arn = cross_region_data_guard.value["source_autonomous_database_arn"]
            }
        }
        dynamic "cross_region_disaster_recovery" {
          for_each = source_configuration.value.cross_region_disaster_recovery
            content {
              is_replicate_automatic_backups = cross_region_disaster_recovery.value["is_replicate_automatic_backups"]
              remote_disaster_recovery_type  = cross_region_disaster_recovery.value["remote_disaster_recovery_type"]
              source_autonomous_database_arn = cross_region_disaster_recovery.value["source_autonomous_database_arn"]
            }
        }
        dynamic "database_clone" {
          for_each = source_configuration.value.database_clone
            content {
              clone_type                    = database_clone.value["clone_type"]
              source_autonomous_database_id = database_clone.value["source_autonomous_database_id"]
            }
        }
        dynamic "point_in_time_restore" {
          for_each = source_configuration.value.point_in_time_restore
            content {
              clone_table_space_list                = point_in_time_restore.value["clone_table_space_list"]
              clone_type                            = point_in_time_restore.value["clone_type"]
              source_autonomous_database_id         = point_in_time_restore.value["source_autonomous_database_id"]
              timestamp                             = point_in_time_restore.value["timestamp"]
              use_latest_available_backup_timestamp = point_in_time_restore.value["use_latest_available_backup_timestamp"]
            }
        }
        dynamic "restore_from_backup" {
          for_each = source_configuration.value.restore_from_backup
            content {
              autonomous_database_backup_id = restore_from_backup.value["autonomous_database_backup_id"]
              clone_table_space_list        = restore_from_backup.value["clone_table_space_list"]
              clone_type                    = restore_from_backup.value["clone_type"]
            }
        }
      }
  }
  dynamic "transportable_tablespace" {
    for_each = var.odb_autonomous_database_transportable_tablespace
      content {
        tts_bundle_url = transportable_tablespace.value["tts_bundle_url"]
      }
  }
}
