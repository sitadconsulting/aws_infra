resource "aws_fsx_openzfs_volume" "fsx_openzfs_volume" {
  copy_tags_to_snapshots           = var.fsx_openzfs_volume_copy_tags_to_snapshots
  data_compression_type            = var.fsx_openzfs_volume_data_compression_type
  delete_volume_options            = var.fsx_openzfs_volume_delete_volume_options
  name                             = var.fsx_openzfs_volume_name
  parent_volume_id                 = var.fsx_openzfs_volume_parent_volume_id
  read_only                        = var.fsx_openzfs_volume_read_only
  record_size_kib                  = var.fsx_openzfs_volume_record_size_kib
  storage_capacity_quota_gib       = var.fsx_openzfs_volume_storage_capacity_quota_gib
  storage_capacity_reservation_gib = var.fsx_openzfs_volume_storage_capacity_reservation_gib
  tags                             = var.fsx_openzfs_volume_tags
  volume_type                      = var.fsx_openzfs_volume_volume_type  
  
  dynamic "nfs_exports" {
    for_each = var.fsx_openzfs_volume_nfs_exports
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
  dynamic "origin_snapshot" {
    for_each = var.fsx_openzfs_volume_origin_snapshot
      content {
        copy_strategy = origin_snapshot.value["copy_strategy"]
        snapshot_arn  = origin_snapshot.value["snapshot_arn"]
      }
  }
  dynamic "user_and_group_quotas" {
    for_each = var.fsx_openzfs_volume_user_and_group_quotas
      content {
        id                         = user_and_group_quotas.value["id"]
        storage_capacity_quota_gib = user_and_group_quotas.value["storage_capacity_quota_gib"]
        type                       = user_and_group_quotas.value["type"]
      }
}
}
