resource "aws_neptune_global_cluster" "neptune_global_cluster" {
  global_cluster_identifier    = var.neptune_global_cluster_global_cluster_identifier
  deletion_protection          = var.neptune_global_cluster_deletion_protection
  engine                       = var.neptune_global_cluster_engine
  engine_version               = var.neptune_global_cluster_engine_version
  source_db_cluster_identifier = var.neptune_global_cluster_source_db_cluster_identifier
  storage_encrypted            = var.neptune_global_cluster_storage_encrypted
}
