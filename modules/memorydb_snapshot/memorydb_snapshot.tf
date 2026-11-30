resource "aws_memorydb_snapshot" "memorydb_snapshot" {
  cluster_name = var.memorydb_snapshot_cluster_name
  kms_key_arn  = var.memorydb_snapshot_kms_key_arn
  name         = var.memorydb_snapshot_name
  name_prefix  = var.memorydb_snapshot_name_prefix
  tags         = var.memorydb_snapshot_tags
}
