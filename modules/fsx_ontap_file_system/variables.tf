variable "fsx_ontap_file_system_automatic_backup_retention_days" {
  description = "(Optional) Number of days to retain automatic backups. Setting this to 0 disables automatic backups. You can retain automatic backups for a maximum of 90 days"
  type        = number
  default     = null
}
variable "fsx_ontap_file_system_daily_automatic_backup_start_time" {
  description = "(Optional) Recurring daily time, in the format HH:MM. HH is the zero-padded hour of the day (0-23), and MM is the zero-padded minute of the hour. For example, 05:00 specifies 5 AM daily. Requires automatic_backup_retention_days to be set"
  type        = string
  default     = null
}
variable "fsx_ontap_file_system_deployment_type" {
  description = "(Required) Filesystem deployment type. Supports MULTI_AZ_1, MULTI_AZ_2, SINGLE_AZ_1, and SINGLE_AZ_2"
  type        = string
}
variable "fsx_ontap_file_system_endpoint_ip_address_range" {
  description = "(Optional) IP address range in which the endpoints to access your file system will be created. By default, Amazon FSx selects an unused IP address range for you from the 198.19.* range. Note that the 198.19.* range is also used by AWS services such as WorkSpaces and AppStream 2.0 for their management network interfaces"
  type        = string
  default     = null
}
variable "fsx_ontap_file_system_fsx_admin_password" {
  description = "(Optional) ONTAP administrative password for the fsxadmin user that you can use to administer your file system using the ONTAP CLI and REST API"
  type        = string
  default     = null
}
variable "fsx_ontap_file_system_ha_pairs" {
  description = "(Optional) Number of ha_pairs to deploy for the file system. Valid value is 1 for SINGLE_AZ_1 or MULTI_AZ_1 and MULTI_AZ_2. Valid values are 1 through 12 for SINGLE_AZ_2"
  type        = number
  default     = null
}
variable "fsx_ontap_file_system_kms_key_id" {
  description = "(Optional) ARN for the KMS Key to encrypt the file system at rest, Defaults to an AWS managed KMS Key"
  type        = string
  default     = null
}
variable "fsx_ontap_file_system_network_type" {
  description = "(Optional) Network type. Valid values are IPV4 and DUAL. Default value is IPV4"
  type        = string
  default     = null
}
variable "fsx_ontap_file_system_preferred_subnet_id" {
  description = "(Required) ID for a subnet. A subnet is a range of IP addresses in your VPC"
  type        = string
}
variable "fsx_ontap_file_system_route_table_ids" {
  description = "(Optional) VPC route tables in which your file system's endpoints will be created. You should specify all VPC route tables associated with the subnets in which your clients are located. By default, Amazon FSx selects your VPC's default route table"
  type        = list(string)
  default     = null
}
variable "fsx_ontap_file_system_security_group_ids" {
  description = "(Optional) List of IDs for the security groups that apply to the specified network interfaces created for file system access. These security groups will apply to all network interfaces"
  type        = list(string)
  default     = null
}
variable "fsx_ontap_file_system_storage_capacity" {
  description = "(Required) Storage capacity (GiB) of the file system. Valid values between 1024 and 196608 for file systems with deployment_type SINGLE_AZ_1 and MULTI_AZ_1. Valid values are between 1024 and 524288 for MULTI_AZ_2. Valid values between 1024 (1024 per ha pair) and 1048576 for file systems with deployment_type SINGLE_AZ_2. For SINGLE_AZ_2, the 1048576 (1PB) maximum is only supported when using 2 or more ha_pairs, the maximum is 524288 (512TB) when using 1 ha_pair"
  type        = number
}
variable "fsx_ontap_file_system_storage_type" {
  description = "(Optional) Filesystem storage type. Defaults to SSD"
  type        = string
  default     = null
}
variable "fsx_ontap_file_system_subnet_ids" {
  description = "(Required) List of IDs for the subnets that the file system will be accessible from. Up to 2 subnets can be provided"
  type        = list(string)
}
variable "fsx_ontap_file_system_tags" {
  description = "(Optional) Map of tags to assign to the file system"
  type        = map(string)
  default     = {}
}
variable "fsx_ontap_file_system_throughput_capacity" {
  description = "(Optional) Sets the throughput capacity (in MBps) for the file system that you're creating. Valid values are 128, 256, 512, 1024, 2048, and 4096. This parameter is only supported when not using the ha_pairs parameter. Either throughput_capacity or throughput_capacity_per_ha_pair must be specified"
  type        = number
  default     = null
}
variable "fsx_ontap_file_system_throughput_capacity_per_ha_pair" {
  description = "(Optional) Sets the per-HA-pair throughput capacity (in MBps) for the file system that you're creating, as opposed to throughput_capacity which specifies the total throughput capacity for the file system. Valid value for MULTI_AZ_1 and SINGLE_AZ_1 are 128, 256, 512, 1024, 2048, and 4096. Valid values for deployment type MULTI_AZ_2 and SINGLE_AZ_2 are 384,768,1536,3072,6144 where ha_pairs is 1. Valid values for deployment type SINGLE_AZ_2 are 1536, 3072, and 6144 where ha_pairs is greater than 1. This parameter is only supported when specifying the ha_pairs parameter. Either throughput_capacity or throughput_capacity_per_ha_pair must be specified"
  type        = number
  default     = null
}
variable "fsx_ontap_file_system_weekly_maintenance_start_time" {
  description = "(Optional) Preferred start time (in d:HH:MM format) to perform weekly maintenance, in the UTC time zone"
  type        = string
  default     = null
}
variable "fsx_ontap_file_system_disk_iops_configuration" {
  description = "(Optional) SSD IOPS configuration for the Amazon FSx for NetApp ONTAP file system"
  type        = list(object({
    iops = optional(number)
    mode = optional(string)
  }))
  default     = []
}
