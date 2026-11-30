resource "aws_neptune_cluster_snapshot" "neptune_cluster_snapshot" {
  db_cluster_identifier          = var.neptune_cluster_snapshot_db_cluster_identifier
  db_cluster_snapshot_identifier = var.neptune_cluster_snapshot_db_cluster_snapshot_identifier
}
