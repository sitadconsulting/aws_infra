variable "fsx_windows_file_system_active_directory_id" {
  description = "(Optional) ID for an existing Microsoft Active Directory instance that the file system should join when it's created. Cannot be specified with self_managed_active_directory"
  type        = string
  default     = null
}
variable "fsx_windows_file_system_aliases" {
  description = "(Optional) Array DNS alias names that you want to associate with the Amazon FSx file system. For more information"
  type        = list(string)
  default     = null
}
variable "fsx_windows_file_system_automatic_backup_retention_days" {
  description = "(Optional) Number of days to retain automatic backups. Minimum of 0 and maximum of 90. Defaults to 7. Set to 0 to disable"
  type        = number
  default     = null
}
variable "fsx_windows_file_system_backup_id" {
  description = "(Optional) ID of the source backup to create the filesystem from"
  type        = string
  default     = null
}
variable "fsx_windows_file_system_copy_tags_to_backups" {
  description = "Optional) Whether to copy tags on the file system to backups. Defaults to false"
  type        = bool
  default     = null
}
variable "fsx_windows_file_system_daily_automatic_backup_start_time" {
  description = "(Optional) Preferred time (in HH:MM format) to take daily automatic backups, in the UTC time zone"
  type        = string
  default     = null
}
variable "fsx_windows_file_system_deployment_type" {
  description = "(Optional) File system deployment type. Valid values are MULTI_AZ_1, SINGLE_AZ_1 and SINGLE_AZ_2. Default value is SINGLE_AZ_1"
  type        = string
  default     = null
}
variable "fsx_windows_file_system_final_backup_tags" {
  description = "(Optional) Map of tags to apply to the file system's final backup"
  type        = map(string)
  default     = {}
}
variable "fsx_windows_file_system_kms_key_id" {
  description = "(Optional) ARN for the KMS Key to encrypt the file system at rest. Defaults to an AWS managed KMS Key"
  type        = string
  default     = null
}
variable "fsx_windows_file_system_network_type" {
  description = "(Optional) Network type. Valid values are IPV4 and DUAL. Default value is IPV4"
  type        = string
  default     = null
}
variable "fsx_windows_file_system_preferred_subnet_id" {
  description = "(Optional) Subnet in which you want the preferred file server to be located. Required for when deployment type is MULTI_AZ_1"
  type        = string
  default     = null
}
variable "fsx_windows_file_system_security_group_ids" {
  description = "(Optional) List of IDs for the security groups that apply to the specified network interfaces created for file system access. These security groups will apply to all network interfaces"
  type        = list(string)
  default     = null
}
variable "fsx_windows_file_system_skip_final_backup" {
  description = "(Optional) When enabled, will skip the default final backup taken when the file system is deleted. This configuration must be applied separately before attempting to delete the resource to have the desired behavior. Defaults to false"
  type        = bool
  default     = null
}
variable "fsx_windows_file_system_storage_capacity" {
  description = "(Optional) Storage capacity (GiB) of the file system. Minimum of 32 and maximum of 65536. If the storage type is set to HDD the minimum value is 2000. Required when not creating filesystem for a backup"
  type        = number
  default     = null
}
variable "fsx_windows_file_system_storage_type" {
  description = "(Optional) Storage type. Valid values are SSD and HDD. HDD is supported on SINGLE_AZ_2 and MULTI_AZ_1 Windows file system deployment types. Default value is SSD"
  type        = string
  default     = null
}
variable "fsx_windows_file_system_subnet_ids" {
  description = "(Required) List of IDs for the subnets that the file system will be accessible from. To specify more than a single subnet set deployment_type to MULTI_AZ_1"
  type        = list(string)
}
variable "fsx_windows_file_system_tags" {
  description = "(Optional) Map of tags to assign to the file system"
  type        = map(string)
  default     = {}
}
variable "fsx_windows_file_system_throughput_capacity" {
  description = "(Required) Throughput (megabytes per second) of the file system"
  type        = number
  default     = null
}
variable "fsx_windows_file_system_weekly_maintenance_start_time" {
  description = "(Optional) Preferred start time (in d:HH:MM format) to perform weekly maintenance, in the UTC time zone"
  type        = string
  default     = null
}
variable "fsx_windows_file_system_audit_log_configuration" {
  description = "(Optional) Configuration that Amazon FSx for Windows File Server uses to audit and log user accesses of files, folders, and file shares on the Amazon FSx for Windows File Server file system"
  type        = list(object({
    audit_log_destination             = optional(string)
    file_access_audit_log_level       = optional(string)
    file_share_access_audit_log_level = optional(string)
  }))
  default     = [] 
}
variable "fsx_windows_file_system_disk_iops_configuration" {
  description = "(Optional) SSD IOPS configuration for the Amazon FSx for Windows File Server file system"
  type        = list(object({
    iops = optional(number)
    mode = optional(string)
  }))
  default     = [] 
}
variable "fsx_windows_file_system_self_managed_active_directory" {
  description = "(Optional) Configuration block that Amazon FSx uses to join the Windows File Server instance to your self-managed (including on-premises) Microsoft Active Directory (AD) directory. Cannot be specified with active_directory_id"
  type        = list(object({
    dns_ips                                = list(string)
    domain_join_service_account_secret     = optional(string)
    domain_name                            = string
    file_system_administrators_group       = optional(string)
    organizational_unit_distinguished_name = optional(string)
    password                               = optional(string)
    password_wo                            = optional(string)
    password_wo_version                    = optional(number)
    username                               = optional(string)
  }))
  default     = []  
}
