variable "fsx_openzfs_snapshot_name" {
  description = "(Required) Name of the Snapshot. You can use a maximum of 203 alphanumeric characters plus either _ or - or : or . for the name"
  type        = string
}
variable "fsx_openzfs_snapshot_tags" {
  description = "(Optional) Map of tags to assign to the file system"
  type        = map(string)
  default     = {}
}
variable "fsx_openzfs_snapshot_volume_id" {
  description = "(Required) ID of the volume to snapshot. This can be the root volume or a child volume"
  type        = string
}
