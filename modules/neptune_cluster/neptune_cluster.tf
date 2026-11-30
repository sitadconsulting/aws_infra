resource "aws_neptune_cluster" "neptune_cluster" {
  allow_major_version_upgrade           = var.neptune_cluster_allow_major_version_upgrade
  apply_immediately                     = var.neptune_cluster_apply_immediately
  availability_zones                    = var.neptune_cluster_availability_zones
  backup_retention_period               = var.neptune_cluster_backup_retention_period
  cluster_identifier                    = var.neptune_cluster_cluster_identifier
  cluster_identifier_prefix             = var.neptune_cluster_cluster_identifier_prefix
  copy_tags_to_snapshot                 = var.neptune_cluster_copy_tags_to_snapshot
  deletion_protection                   = var.neptune_cluster_deletion_protection
  enable_cloudwatch_logs_exports        = var.neptune_cluster_enable_cloudwatch_logs_exports
  engine                                = var.neptune_cluster_engine
  engine_version                        = var.neptune_cluster_engine_version
  final_snapshot_identifier             = var.neptune_cluster_final_snapshot_identifier
  global_cluster_identifier             = var.neptune_cluster_global_cluster_identifier
  iam_roles                             = var.neptune_cluster_iam_roles
  iam_database_authentication_enabled   = var.neptune_cluster_iam_database_authentication_enabled
  kms_key_arn                           = var.neptune_cluster_kms_key_arn
  neptune_cluster_parameter_group_name  = var.neptune_cluster_neptune_cluster_parameter_group_name
  neptune_instance_parameter_group_name = var.neptune_cluster_neptune_instance_parameter_group_name
  neptune_subnet_group_name             = var.neptune_cluster_neptune_subnet_group_name
  network_type                          = var.neptune_cluster_network_type
  port                                  = var.neptune_cluster_port
  preferred_backup_window               = var.neptune_cluster_preferred_backup_window
  preferred_maintenance_window          = var.neptune_cluster_preferred_maintenance_window
  replication_source_identifier         = var.neptune_cluster_replication_source_identifier
  skip_final_snapshot                   = var.neptune_cluster_skip_final_snapshot
  snapshot_identifier                   = var.neptune_cluster_snapshot_identifier
  storage_encrypted                     = var.neptune_cluster_storage_encrypted
  storage_type                          = var.neptune_cluster_storage_type 
  tags                                  = var.neptune_cluster_tags
  vpc_security_group_ids                = var.neptune_cluster_vpc_security_group_ids

  dynamic "serverless_v2_scaling_configuration" {
    for_each = var.neptune_cluster_serverless_v2_scaling_configuration
      content {
        min_capacity = serverless_v2_scaling_configuration.value["min_capacity"]
        max_capacity = serverless_v2_scaling_configuration.value["max_capacity"]
      }
  }
}
