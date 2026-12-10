resource "aws_fsx_openzfs_snapshot" "fsx_openzfs_snapshot" {
  name      = var.fsx_openzfs_snapshot_name
  tags      = var.fsx_openzfs_snapshot_tags
  volume_id = var.fsx_openzfs_snapshot_volume_id
}
