resource "aws_fsx_backup" "fsx_backup" {
  file_system_id = var.fsx_backup_file_system_id
  tags           = var.fsx_backup_tags
  volume_id      = var.fsx_backup_volume_id
}
