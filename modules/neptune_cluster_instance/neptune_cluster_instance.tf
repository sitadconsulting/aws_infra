resource "aws_neptune_cluster_instance" "neptune_cluster_instance" {
  apply_immediately            = var.neptune_cluster_instance_apply_immediately
  auto_minor_version_upgrade   = var.neptune_cluster_instance_auto_minor_version_upgrade
  availability_zone            = var.neptune_cluster_instance_availability_zone
  cluster_identifier           = var.neptune_cluster_instance_cluster_identifier
  engine                       = var.neptune_cluster_instance_engine
  engine_version               = var.neptune_cluster_instance_engine_version
  identifier                   = var.neptune_cluster_instance_identifier
  identifier_prefix            = var.neptune_cluster_instance_identifier_prefix
  instance_class               = var.neptune_cluster_instance_instance_class
  neptune_subnet_group_name    = var.neptune_cluster_instance_neptune_subnet_group_name
  neptune_parameter_group_name = var.neptune_cluster_instance_neptune_parameter_group_name
  port                         = var.neptune_cluster_instance_port
  preferred_backup_window      = var.neptune_cluster_instance_preferred_backup_window
  preferred_maintenance_window = var.neptune_cluster_instance_preferred_maintenance_window
  promotion_tier               = var.neptune_cluster_instance_promotion_tier
  publicly_accessible          = var.neptune_cluster_instance_publicly_accessible
  skip_final_snapshot          = var.neptune_cluster_instance_skip_final_snapshot
  tags                         = var.neptune_cluster_instance_tags
}
