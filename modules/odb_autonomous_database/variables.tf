variable "odb_autonomous_database_admin_password" {
  description = " (Optional) Sensitive password for the ADMIN user. Must be between 12 and 30 characters. This value is stored in Terraform state. Conflicts with admin_password_source and admin_password_wo"
  type        = string
  default     = null
} 
variable "odb_autonomous_database_admin_password_wo" {
  description = "(Optional) Sensitive write-only password for the ADMIN user. Must be between 12 and 30 characters. The value is sent to AWS but is never stored in Terraform plan or state. Requires Terraform 1.11 or later. Set admin_password_wo_version with this argument. Conflicts with admin_password and admin_password_source"
  type        = string
  default     = null
}
variable "odb_autonomous_database_admin_password_wo_version" {
  description = "(Optional) Arbitrary integer stored in state. Change this value together with admin_password_wo to rotate the ADMIN password"
  type        = string
  default     = null
}
variable "odb_autonomous_database_allowlisted_ips" {
  description = "(Optional) List of between 1 and 1024 IP addresses allowed to access the database"
  type        = list(string)
  default     = null
}
variable "odb_autonomous_database_auto_refresh_frequency_in_seconds" {
  description = "(Optional) Automatic refresh frequency, in seconds, for a refreshable clone"
  type        = number
  default     = null
}
variable "odb_autonomous_database_auto_refresh_point_lag_in_seconds" {
  description = "(Optional) Refresh lag, in seconds, between a refreshable clone and its source"
  type        = number
  default     = null
}
variable "odb_autonomous_database_autonomous_maintenance_schedule_type" {
  description = "(Optional) Maintenance schedule type. Valid values are EARLY and REGULAR"
  type        = string
  default     = null
}
variable "odb_autonomous_database_backup_retention_period_in_days" {
  description = "(Optional) Automatic backup retention period, in days"
  type        = number
  default     = null
}
variable "odb_autonomous_database_byol_compute_count_limit" {
  description = "(Optional) Maximum compute capacity under the bring-your-own-license model. Minimum value is 2"
  type        = number
  default     = null
}
variable "odb_autonomous_database_character_set" {
  description = "(Optional) Database character set. Changing this value creates a new resource"
  type        = string
  default     = null
}
variable "odb_autonomous_database_compute_count" {
  description = "(Optional) Compute capacity in ECPUs or OCPUs. Valid values are from 0.1 through 512"
  type        = number
  default     = null
}
variable "odb_autonomous_database_cpu_core_count" {
  description = "(Optional) Allocated CPU core count. Valid values are from 1 through 128"
  type        = number
  default     = null
}
variable "odb_autonomous_database_data_storage_size_in_gbs" {
  description = "(Optional) Data volume size in GB. Valid values are from 20 through 393216"
  type        = number
  default     = null
}
variable "odb_autonomous_database_data_storage_size_in_tbs" {
  description = "(Optional) Data volume size in TB. Configured values must be whole numbers from 1 through 384. When this argument is omitted, AWS can return a fractional value, for example when storage is configured in GB"
  type        = number
  default     = null
}
variable "odb_autonomous_database_database_edition" {
  description = "(Optional) Oracle Database edition. Valid values are STANDARD_EDITION and ENTERPRISE_EDITION"
  type        = string
  default     = null
}
variable "odb_autonomous_database_db_name" {
  description = "(Optional) Database name. Must begin with a letter, contain only alphanumeric characters, and contain at most 30 characters"
  type        = string
  default     = null
}
variable "odb_autonomous_database_db_version" {
  description = "(Optional) Oracle Database software version"
  type        = string
  default     = null
}
variable "odb_autonomous_database_db_workload" {
  description = "(Optional) Database workload. Valid values are OLTP, AJD, APEX, and LH"
  type        = string
  default     = null
}
variable "odb_autonomous_database_display_name" {
  description = "(Optional) User-friendly database name"
  type        = string
  default     = null
}
variable "odb_autonomous_database_encryption_key_provider" {
  description = "(Optional) Encryption key provider. Valid configurable values are ORACLE_MANAGED and AWS_KMS"
  type        = string
  default     = null
}
variable "odb_autonomous_database_is_auto_scaling_enabled" {
  description = "(Optional) Whether automatic compute scaling is enabled"
  type        = bool
  default     = null
}
variable "odb_autonomous_database_is_auto_scaling_for_storage_enabled" {
  description = "(Optional) Whether automatic storage scaling is enabled"
  type        = bool
  default     = null
}
variable "odb_autonomous_database_is_backup_retention_locked" {
  description = "(Optional) Whether the backup retention period is locked against shortening"
  type        = bool
  default     = null
}
variable "odb_autonomous_database_is_local_data_guard_enabled" {
  description = "(Optional) Whether local Oracle Data Guard is enabled"
  type        = bool
  default     = null
}
variable "odb_autonomous_database_is_mtls_connection_required" {
  description = "(Optional) Whether mutual TLS is required for database connections"
  type        = bool
  default     = null
}
variable "odb_autonomous_database_is_refreshable_clone" {
  description = "(Optional) Whether the database is a refreshable clone"
  type        = bool
  default     = null
}
variable "odb_autonomous_database_kms_key_id" {
  description = "(Optional) ARN of the AWS KMS key used when encryption_key_provider is AWS_KMS"
  type        = string
  default     = null
}
variable "odb_autonomous_database_license_model" {
  description = "(Optional) Oracle license model. Valid values are BRING_YOUR_OWN_LICENSE and LICENSE_INCLUDED"
  type        = string
  default     = null
}
variable "odb_autonomous_database_local_adg_auto_failover_max_data_loss_limit" {
  description = "(Optional) Maximum data-loss limit, in seconds, for automatic local Data Guard failover"
  type        = number
  default     = null
}
variable "odb_autonomous_database_ncharacter_set" {
  description = "(Optional) National character set. Changing this value creates a new resource"
  type        = string
  default     = null
}
variable "odb_autonomous_database_odb_network_id" {
  description = "(Optional) ID of the ODB network used by the database. Changing this value creates a new resource"
  type        = string
  default     = null
}
variable "odb_autonomous_database_open_mode" {
  description = "(Optional) Database open mode"
  type        = string
  default     = null
}
variable "odb_autonomous_database_permission_level" {
  description = "(Optional) Database permission level"
  type        = string
  default     = null
}
variable "odb_autonomous_database_private_endpoint_ip" {
  description = "(Optional) Private endpoint IP address"
  type        = string
  default     = null
}
variable "odb_autonomous_database_private_endpoint_label" {
  description = "(Optional) Private endpoint label"
  type        = string
  default     = null
}
variable "odb_autonomous_database_refreshable_mode" {
  description = "(Optional) Refresh mode for a refreshable clone"
  type        = string
  default     = null
}
variable "odb_autonomous_database_resource_pool_leader_id" {
  description = "(Optional) ID of the resource-pool leader Autonomous Database"
  type        = string
  default     = null
}
variable "odb_autonomous_database_source" {
  description = "(Optional) Source from which to create the database. Valid values are NONE, DATABASE, BACKUP_FROM_ID, BACKUP_FROM_TIMESTAMP, CROSS_REGION_DATAGUARD, CROSS_REGION_DISASTER_RECOVERY, and CLONE_TO_REFRESHABLE. Changing this value creates a new resource"
  type        = string
  default     = null
}
variable "odb_autonomous_database_standby_allowlisted_ips" {
  description = "(Optional) List of between 1 and 1024 IP addresses allowed to access the standby database"
  type        = list(string)
  default     = null
}
variable "odb_autonomous_database_standby_allowlisted_ips_source" {
  description = "(Optional) Source of the standby allowlist. Valid values are PRIMARY, SEPARATE, and NOT_APPLICABLE"
  type        = string
  default     = null
}
variable "odb_autonomous_database_tags" {
  description = "(Optional) Map of tags assigned to the resource"
  type        = map(string)
  default     = {}
}
variable "odb_autonomous_database_time_of_auto_refresh_start" {
  description = "(Optional) RFC3339 timestamp at which automatic refresh begins"
  type        = string
  default     = null
}
variable "odb_autonomous_database_admin_password_source" {
  description = "(Optional) Source of the ADMIN password. Conflicts with admin_password and admin_password_wo"
  type        = list(object({
    customer_managed_aws_secret = list(object({
      external_id_type = string
      iam_role_arn     = string
      secret_arn       = string
    }))
  }))
  default     = []
}
variable "odb_autonomous_database_customer_contacts_to_send_to_oci" {
  description = "(Optional) Customer contacts that receive operational notifications from OCI"
  type        = list(object({
    email = string
  }))
  default     = []
}
variable "odb_autonomous_database_db_tools_details" {
  description = "(Optional) Database management tools to enable"
  type        = list(object({
    compute_count            = optional(number)
    is_enabled               = optional(bool)
    max_idle_time_in_minutes = optional(number)
    name                     = optional(string)
  }))
  default     = []
}
variable "odb_autonomous_database_long_term_backup_schedule" {
  description = "(Optional) Long-term backup schedule"
  type        = list(object({
    is_disabled              = optional(bool)
    repeat_cadence           = optional(string)
    retention_period_in_days = optional(number)
    time_of_backup           = optional(string)
  }))
  default     = []
}
variable "odb_autonomous_database_resource_pool_summary" {
  description = "(Optional) Resource pool configuration"
  type        = list(object({
    is_disabled              = optional(bool)
    pool_size                = optional(number)
    pool_storage_size_in_tbs = optional(number)
  }))
  default     = []
}
variable "odb_autonomous_database_scheduled_operations" {
  description = "(Optional) Scheduled database start and stop times"
  type        = list(object({
    day_of_week          = string 
    scheduled_start_time = optional(string)
    scheduled_stop_time  = optional(string)
  }))
  default     = []
}
variable "odb_autonomous_database_source_configuration" {
  description = "(Optional) Source-specific configuration used during creation"
  type        = list(object({
    clone_to_refreshable           = optional(list(object({
      auto_refresh_frequency_in_seconds = optional(number)
      auto_refresh_point_lag_in_seconds = optional(number)
      clone_type                        = optional(string)
      open_mode                         = optional(string)
      refreshable_mode                  = optional(string)
      source_autonomous_database_id     = string
      time_of_auto_refresh_start        = optional(string)
    })), [])
    cross_region_data_guard        = optional(list(object({
      source_autonomous_database_arn = string
    })), [])
    cross_region_disaster_recovery = optional(list(object({
      is_replicate_automatic_backups = optional(bool)
      remote_disaster_recovery_type  = string
      source_autonomous_database_arn = string
    })), [])
    database_clone                 = optional(list(object({
      clone_type                    = string
      source_autonomous_database_id = string
    })), [])
    point_in_time_restore          = optional(list(object({
      clone_table_space_list                = optional(list(number))
      clone_type                            = string
      source_autonomous_database_id         = string
      timestamp                             = optional(string)
      use_latest_available_backup_timestamp = optional(bool)
    })), [])
    restore_from_backup            = optional(list(object({
      autonomous_database_backup_id = string
      clone_table_space_list        = optional(list(number))
      clone_type                    = string
    })), [])
  }))
  default     = []
}
variable "odb_autonomous_database_transportable_tablespace" {
  description = "(Optional) Transportable tablespace configuration"
  type        = list(object({
    tts_bundle_url = optional(string)
  }))
  default     = []
}
