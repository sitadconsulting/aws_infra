variable "fsx_openzfs_file_system_automatic_backup_retention_days" {
  description = "(Optional) Number of days to retain automatic backups. Setting this to 0 disables automatic backups. You can retain automatic backups for a maximum of 90 days"
  type        = number
  default     = null
}
variable "fsx_openzfs_file_system_backup_id" {
  description = "(Optional) ID of the source backup to create the filesystem from"
  type        = string
  default     = null
}
variable "fsx_openzfs_file_system_copy_tags_to_backups" {
  description = "(Optional) Whether tags for the file system should be copied to backups. Default value is false"
  type        = bool
  default     = null
}
variable "fsx_openzfs_file_system_copy_tags_to_volumes" {
  description = "(Optional) Whether tags for the file system should be copied to snapshots. Default value is false"
  type        = bool
  default     = null
}
variable "fsx_openzfs_file_system_daily_automatic_backup_start_time" {
  description = "(Optional) Recurring daily time, in the format HH:MM. HH is the zero-padded hour of the day (0-23), and MM is the zero-padded minute of the hour. For example, 05:00 specifies 5 AM daily. Requires automatic_backup_retention_days to be set"
  type        = string
  default     = null
}
variable "fsx_openzfs_file_system_delete_options" {
  description = "(Optional) List of delete options, which at present supports only one value that specifies whether to delete all child volumes and snapshots when the file system is deleted. Valid values: DELETE_CHILD_VOLUMES_AND_SNAPSHOTS"
  type        = list(string)
  default     = null
}
variable "fsx_openzfs_file_system_deployment_type" {
  description = "(Required) Filesystem deployment type"
  type        = string
}
variable "fsx_openzfs_file_system_endpoint_ip_address_range" {
  description = "(Optional) (Multi-AZ only) Specifies the IP address range in which the endpoints to access your file system will be created"
  type        = string
  default     = null
}
variable "fsx_openzfs_file_system_final_backup_tags" {
  description = "(Optional) Map of tags to apply to the file system's final backup"
  type        = map(string)
  default     = {}
}
variable "fsx_openzfs_file_system_kms_key_id" {
  description = "(Optional) ARN for the KMS Key to encrypt the file system at rest, Defaults to an AWS managed KMS Key"
  type        = string
  default     = null
}
variable "fsx_openzfs_file_system_network_type" {
  description = "(Optional) Network type. Valid values are IPV4 and DUAL. Default value is IPV4"
  type        = string
  default     = null
}
variable "fsx_openzfs_file_system_preferred_subnet_id" {
  description = "(Optional) (Multi-AZ only) Required when deployment_type is set to MULTI_AZ_1. This specifies the subnet in which you want the preferred file server to be located"
  type        = string
  default     = null
}
variable "fsx_openzfs_file_system_route_table_ids" {
  description = "(Optional) (Multi-AZ only) Specifies the route tables in which Amazon FSx creates the rules for routing traffic to the correct file server. You should specify all VPC route tables associated with the subnets in which your clients are located. By default, Amazon FSx selects your VPC's default route table"
  type        = list(string)
  default     = null
}
variable "fsx_openzfs_file_system_security_group_ids" {
  description = "(Optional) List of IDs for the security groups that apply to the specified network interfaces created for file system access. These security groups will apply to all network interfaces"
  type        = list(string)
  default     = null
}
variable "fsx_openzfs_file_system_skip_final_backup" {
  description = "(Optional) When enabled, will skip the default final backup taken when the file system is deleted. This configuration must be applied separately before attempting to delete the resource to have the desired behavior. Defaults to false"
  type        = bool
  default     = null
}
variable "fsx_openzfs_file_system_storage_capacity" {
  description = "(Optional) Storage capacity (GiB) of the file system. Valid values between 64 and 524288. Required when storage_type is set to SSD. Must not be set when storage_type is set to INTELLIGENT_TIERING"
  type        = number
  default     = null
}
variable "fsx_openzfs_file_system_storage_type" {
  description = "(Optional) Filesystem storage type. Valid values are SSD and INTELLIGENT_TIERING. INTELLIGENT_TIERING requires deployment_type to be MULTI_AZ_1"
  type        = string
  default     = null
}
variable "fsx_openzfs_file_system_subnet_ids" {
  description = "(Required) List of IDs for the subnets that the file system will be accessible from"
  type        = list(string)
}
variable "fsx_openzfs_file_system_tags" {
  description = "(Optional) Map of tags to assign to the file system"
  type        = map(string)
  default     = {}
}
variable "fsx_openzfs_file_system_throughput_capacity" {
  description = "(Required) Throughput (MB/s) of the file system. Valid values depend on deployment_type. Must be one of 64, 128, 256, 512, 1024, 2048, 3072, 4096 for SINGLE_AZ_1. Must be one of 160, 320, 640, 1280, 2560, 3840, 5120, 7680, 10240 for SINGLE_AZ_2"
  type        = number
}
variable "fsx_openzfs_file_system_weekly_maintenance_start_time" {
  description = "(Optional) Preferred start time (in d:HH:MM format) to perform weekly maintenance, in the UTC time zone"
  type        = string
  default     = null
}
variable "fsx_openzfs_file_system_disk_iops_configuration" {
  description = "(Optional) SSD IOPS configuration for the Amazon FSx for OpenZFS file system"
  type        = list(object({
    iops = optional(number)
    mode = optional(string)
  }))
  default     = []
}
variable "fsx_openzfs_file_system_read_cache_configuration" {
  description = "(Optional) Configuration block for optional provisioned SSD read cache on file systems that use the Intelligent-Tiering storage class. Required when storage_type is set to INTELLIGENT_TIERING"
  type        = list(object({
    size        = optional(number)
    sizing_mode = optional(string)
  }))
  default     = []
}
variable "fsx_openzfs_file_system_root_volume_configuration" {
  description = "(Optional) Configuration for the root volume of the file system. All other volumes are children or the root volume"
  type        = list(object({
    copy_tags_to_snapshots = optional(bool)
    data_compression_type  = optional(string)
    read_only              = optional(bool)
    record_size_kib        = optional(number)
    nfs_exports            = optional(list(object({
      client_configurations = list(object({
        clients = string
        options = list(string)
      }))
    })), [])
    user_and_group_quotas   = optional(list(object({
      id                         = number
      storage_capacity_quota_gib = number
      type                       = string
    })), []) 
  }))
  default     = []
}
