resource "aws_fsx_ontap_volume" "fsx_ontap_volume" {
  bypass_snaplock_enterprise_retention = var.fsx_ontap_volume_bypass_snaplock_enterprise_retention
  copy_tags_to_backups                 = var.fsx_ontap_volume_copy_tags_to_backups
  final_backup_tags                    = var.fsx_ontap_volume_final_backup_tags
  junction_path                        = var.fsx_ontap_volume_junction_path
  name                                 = var.fsx_ontap_volume_name
  ontap_volume_type                    = var.fsx_ontap_volume_ontap_volume_type
  security_style                       = var.fsx_ontap_volume_security_style
  size_in_bytes                        = var.fsx_ontap_volume_size_in_bytes
  size_in_megabytes                    = var.fsx_ontap_volume_size_in_megabytes
  skip_final_backup                    = var.fsx_ontap_volume_skip_final_backup
  snapshot_policy                      = var.fsx_ontap_volume_snapshot_policy
  storage_efficiency_enabled           = var.fsx_ontap_volume_storage_efficiency_enabled
  storage_virtual_machine_id           = var.fsx_ontap_volume_storage_virtual_machine_id
  tags                                 = var.fsx_ontap_volume_tags
  volume_style                         = var.fsx_ontap_volume_volume_style
  volume_type                          = var.fsx_ontap_volume_volume_type 

  dynamic "aggregate_configuration" {
    for_each = var.fsx_ontap_volume_aggregate_configuration
      content {
        aggregates                 = aggregate_configuration.value["aggregates"]
        constituents_per_aggregate = aggregate_configuration.value["constituents_per_aggregate"]
      }
  }
  dynamic "snaplock_configuration" {
    for_each = var.fsx_ontap_volume_snaplock_configuration
      content {
        audit_log_volume           = snaplock_configuration.value["audit_log_volume"]
        privileged_delete          = snaplock_configuration.value["privileged_delete"]
        snaplock_type              = snaplock_configuration.value["snaplock_type"]
        volume_append_mode_enabled = snaplock_configuration.value["volume_append_mode_enabled"] 
        dynamic "autocommit_period" {
          for_each = snaplock_configuration.value.autocommit_period
            content {
              type  = autocommit_period.value["type"]
              value = autocommit_period.value["value"]
            }
        }
        dynamic "retention_period" {
          for_each = snaplock_configuration.value.retention_period
            content {
              dynamic "default_retention" {
                for_each = retention_period.value.default_retention
                  content {
                    type  = default_retention.value["type"]
                    value = default_retention.value["value"]
                  }
              }
              dynamic "maximum_retention" {
                for_each = retention_period.value.maximum_retention
                  content {
                    type  = maximum_retention.value["type"]
                    value = maximum_retention.value["value"]
                  }
              }
              dynamic "minimum_retention" {
                for_each = retention_period.value.minimum_retention
                  content {
                    type  = minimum_retention.value["type"]
                    value = minimum_retention.value["value"]
                  }
              }
            }
        }
      }
  }
  dynamic "tiering_policy" {
    for_each = var.fsx_ontap_volume_tiering_policy
      content {
        cooling_period = tiering_policy.value["cooling_period"]
        name           = tiering_policy.value["name"]
      }
  }
}
