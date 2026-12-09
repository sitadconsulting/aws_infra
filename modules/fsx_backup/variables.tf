variable "fsx_backup_file_system_id" {
  description = "(Optional) ID of the file system to back up. Required if backing up Lustre or Windows file systems"
  type        = string
  default     = null
}
variable "fsx_backup_tags" {
  description = "(Optional) Map of tags to assign to the file system"
  type        = map(string)
  default     = {}
}
variable "fsx_backup_volume_id" {
  description = "(Optional) ID of the volume to back up. Required if backing up a ONTAP Volume"
  type        = string
  default     = null
}
