variable "fsx_openzfs_volume_copy_tags_to_snapshots" {
  description = "(Optional) Whether tags for the file system should be copied to snapshots. Default is false"
  type        = bool
  default     = null
}
variable "fsx_openzfs_volume_data_compression_type" {
  description = "Optional) Method used to compress the data on the volume. Valid values are NONE, ZSTD, or LZ4. Child volumes that don't specify compression option will inherit from parent volume. This option on file system applies to the root volume"
  type        = string
  default     = null
}
variable "fsx_openzfs_volume_delete_volume_options" {
  description = "(Optional) Whether to delete all child volumes and snapshots. Valid values: DELETE_CHILD_VOLUMES_AND_SNAPSHOTS. This configuration must be applied separately before attempting to delete the resource to have the desired behavior"
  type        = string
  default     = null
}
variable "fsx_openzfs_volume_name" {
  description = "(Required) Name of the volume. You can use a maximum of 203 alphanumeric characters, plus the underscore (_) special character"
  type        = string
}
variable "fsx_openzfs_volume_parent_volume_id" {
  description = "(Required) Volume ID of the volume that will be the parent volume for the volume being created, this could be the root volume created from the aws_fsx_openzfs_file_system resource with the root_volume_id or the id property of another aws_fsx_openzfs_volume"
  type        = string
}
variable "fsx_openzfs_volume_read_only" {
  description = "(Optional) Whether the volume is read-only. Default is false"
  type        = bool
  default     = null
}
variable "fsx_openzfs_volume_record_size_kib" {
  description = "(Optional) Record size of an OpenZFS volume, in kibibytes (KiB). Valid values are 4, 8, 16, 32, 64, 128, 256, 512, or 1024 KiB. Default is 128 KiB"
  type        = number
  default     = null
}
variable "fsx_openzfs_volume_storage_capacity_quota_gib" {
  description = "(Optional) Maximum amount of storage in gibibytes (GiB) that the volume can use from its parent"
  type        = number
  default     = null
}
variable "fsx_openzfs_volume_storage_capacity_reservation_gib" {
  description = "(Optional) Amount of storage in gibibytes (GiB) to reserve from the parent volume"
  type        = number
  default     = null
}
variable "fsx_openzfs_volume_tags" {
  description = "(Optional) Map of tags to assign to the file system"
  type        = map(string)
  default     = {}
}
variable "fsx_openzfs_volume_volume_type" {
  description = "(Optional) Volume type. Default is OPENZFS"
  type        = string
  default     = null
}
variable "fsx_openzfs_volume_nfs_exports" {
  description = "(Optional) NFS export configuration for the root volume. Exactly 1 item"
  type        = list(object({
    client_configurations = list(object({
      clients = string
      options = list(string)
    }))
  }))
  default     = []
}
variable "fsx_openzfs_volume_origin_snapshot" {
  description = "(Optional) Configuration to use when creating the OpenZFS volume"
  type        = list(object({
    copy_strategy = string
    snapshot_arn  = string
  }))
  default     = []
}
variable "fsx_openzfs_volume_user_and_group_quotas" {
  description = "(Optional) - Specify how much storage users or groups can use on the volume. Maximum number of items defined by FSx for OpenZFS Resource quota"
  type        = list(object({
    id                         = number
    storage_capacity_quota_gib = number
    type                       = string
  }))
  default     = []
}
