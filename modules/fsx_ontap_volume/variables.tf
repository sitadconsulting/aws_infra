variable "fsx_ontap_volume_bypass_snaplock_enterprise_retention" {
  description = "(Optional) Whether to allow a SnapLock administrator to delete an FSx for ONTAP SnapLock Enterprise volume with unexpired write once, read many (WORM) files. This configuration must be applied separately before attempting to delete the resource to have the desired behavior. Defaults to false"
  type        = bool
  default     = null
}
variable "fsx_ontap_volume_copy_tags_to_backups" {
  description = "(Optional) Whether tags for the volume should be copied to backups. This value defaults to false"
  type        = bool
  default     = null
}
variable "fsx_ontap_volume_final_backup_tags" {
  description = "(Optional) Map of tags to apply to the volume's final backup"
  type        = map(string)
  default     = {}
}
variable "fsx_ontap_volume_junction_path" {
  description = "(Optional) Location in the storage virtual machine's namespace where the volume is mounted. The junction_path must have a leading forward slash, such as /vol3"
  type        = string
  default     = null
}
variable "fsx_ontap_volume_name" {
  description = "(Required) Name of the Volume. You can use a maximum of 203 alphanumeric characters, plus the underscore (_) special character"
  type        = string
}
variable "fsx_ontap_volume_ontap_volume_type" {
  description = "(Optional) Type of volume, valid values are RW, DP. Default value is RW. These can be set by the ONTAP CLI or API. This setting is used as part of migration and replication Migrating to Amazon FSx for NetApp ONTAP"
  type        = string
  default     = null
}
variable "fsx_ontap_volume_security_style" {
  description = "(Optional) Volume security style, Valid values are UNIX, NTFS, and MIXED"
  type        = string
  default     = null
}
variable "fsx_ontap_volume_size_in_bytes" {
  description = "(Optional) Size of the volume, in megabytes (MB), that you are creating. Can be used for any size but required for volumes over 2 PB. Either size_in_bytes or size_in_megabytes must be specified. Minimum size for FLEXGROUP volumes are 100GiB per constituent"
  type        = number
  default     = null
}
variable "fsx_ontap_volume_size_in_megabytes" {
  description = "(Optional) Size of the volume, in megabytes (MB), that you are creating. Supported when creating volumes under 2 PB. Either size_in_bytes or size_in_megabytes must be specified. Minimum size for FLEXGROUP volumes are 100GiB per constituent"
  type        = number
  default     = null
}
variable "fsx_ontap_volume_skip_final_backup" {
  description = "(Optional) Whether to skip the default final backup taken when the volume is deleted. This configuration must be applied separately before attempting to delete the resource to have the desired behavior. Defaults to false"
  type        = bool
  default     = null
}
variable "fsx_ontap_volume_snapshot_policy" {
  description = "(Optional) Snapshot policy for the volume"
  type        = string
  default     = null
}
variable "fsx_ontap_volume_storage_efficiency_enabled" {
  description = "(Optional) Whether to enable deduplication, compression, and compaction storage efficiency features on the volume"
  type        = bool
  default     = null
}
variable "fsx_ontap_volume_storage_virtual_machine_id" {
  description = "(Required) Storage virtual machine in which to create the volume"
  type        = string
}
variable "fsx_ontap_volume_tags" {
  description = "(Optional) Map of tags to assign to the volume"
  type        = map(string)
  default     = {}
}
variable "fsx_ontap_volume_volume_style" {
  description = "(Optional) Styles of volume, valid values are FLEXVOL, FLEXGROUP. Default value is FLEXVOL. FLEXGROUPS have a larger minimum and maximum size"
  type        = string
  default     = null
}
variable "fsx_ontap_volume_volume_type" {
  description = "(Optional) Type of volume, currently the only valid value is ONTAP"
  type        = string
  default     = null
}
variable "fsx_ontap_volume_aggregate_configuration" {
  description = "(Optional) Aggregate configuration only applies to FLEXGROUP volumes"
  type        = list(object({
    aggregates                 = optional(list(string))
    constituents_per_aggregate = optional(number)
  }))
  default     = []
}
variable "fsx_ontap_volume_snaplock_configuration" {
  description = "(Optional) SnapLock configuration for an FSx for ONTAP volume"
  type        = list(object({
    audit_log_volume           = optional(bool)
    privileged_delete          = optional(string)
    snaplock_type              = 
    volume_append_mode_enabled =
    autocommit_period          = optional(list(object({
      type  = optional(string)
      value = optional(number)
    })). [])
    retention_period           = optional(list(object({
      default_retention = optional(list(object({
        type  = optional(string)
        value = optional(number)
      })), [])
      maximum_retention = optional(list(object({
        type  = optional(string)
        value = optional(number)
      })), [])
      minimum_retention = optional(list(object({
        type  = optional(string)
        value = optional(number)
      })), [])
    })), []) 
  }))
  default     = []
}
variable "fsx_ontap_volume_tiering_policy" {
  description = "(Optional) Data tiering policy for an FSx for ONTAP volume"
  type        = list(object({
    cooling_period = optional(number)
    name           = optional(string)
  }))
  default     = []
}
