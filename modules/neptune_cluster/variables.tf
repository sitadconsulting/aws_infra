variable "neptune_cluster_allow_major_version_upgrade" {
  description = "(Optional) Whether upgrades between different major versions are allowed. You must set it to true when providing an engine_version parameter that uses a different major version than the DB cluster's current version. Default is false"
  type        = bool
  default     = false
}
variable "neptune_cluster_apply_immediately" {
  description = "(Optional) Whether any cluster modifications are applied immediately, or during the next maintenance window. Default is false"
  type        = bool
  default     = false
}
variable "neptune_cluster_availability_zones" {
  description = "(Optional) List of EC2 Availability Zones that instances in the Neptune cluster can be created in"
  type        = list(string)
  default     = null
}
variable "neptune_cluster_backup_retention_period" {
  description = "(Optional) Days to retain backups for. Default 1"
  type        = number
  default     = null
}
variable "neptune_cluster_cluster_identifier" {
  description = "(Optional, Forces new resources) Cluster identifier. If omitted, Terraform will assign a random, unique identifier"
  type        = string
  default     = null
}
variable "neptune_cluster_cluster_identifier_prefix" {
  description = "(Optional, Forces new resource) Creates a unique cluster identifier beginning with the specified prefix. Conflicts with cluster_identifier"
  type        = string
  default     = null
}
variable "neptune_cluster_copy_tags_to_snapshot" {
  description = "Optional) If set to true, tags are copied to any snapshot of the DB cluster that is created"
  type        = bool
  default     = false
}
variable "neptune_cluster_deletion_protection" {
  description = "(Optional) Value that indicates whether the DB cluster has deletion protection enabled.The database can't be deleted when deletion protection is enabled. By default, deletion protection is disabled"
  type        = bool
  default     = null
}
variable "neptune_cluster_enable_cloudwatch_logs_exports" {
  description = "(Optional) List of the log types this DB cluster is configured to export to CloudWatch Logs. Currently only supports audit and slowquery"
  type        = list(string)
  default     = null
}
variable "neptune_cluster_engine" {
  description = "(Optional) Name of the database engine to be used for this Neptune cluster. Defaults to neptune"
  type        = string
  default     = null
}
variable "neptune_cluster_engine_version" {
  description = "(Optional) Database engine version"
  type        = string
  default     = null
}
variable "neptune_cluster_final_snapshot_identifier" {
  description = "(Optional) Name of your final Neptune snapshot when this Neptune cluster is deleted. If omitted, no final snapshot will be made"
  type        = string
  default     = null
}
variable "neptune_cluster_global_cluster_identifier" {
  description = "(Optional) Global cluster identifier specified on aws_neptune_global_cluster"
  type        = string
  default     = null
}
variable "neptune_cluster_iam_roles" {
  description = "(Optional) List of ARNs for the IAM roles to associate to the Neptune Cluster"
  type        = list(string)
  default     = null
}
variable "neptune_cluster_iam_database_authentication_enabled" {
  description = "(Optional) Whether or not mappings of AWS Identity and Access Management (IAM) accounts to database accounts is enabled"
  type        = bool
  default     = null
}
variable "neptune_cluster_kms_key_arn" {
  description = "(Optional) ARN for the KMS encryption key. When specifying kms_key_arn, storage_encrypted needs to be set to true"
  type        = string
  default     = null
}
variable "neptune_cluster_neptune_cluster_parameter_group_name" {
  description = "(Optional) Cluster parameter group to associate with the cluster"
  type        = string
  default     = null
}
variable "neptune_cluster_neptune_instance_parameter_group_name" {
  description = "(Optional) Name of DB parameter group to apply to all instances in the cluster. When upgrading, AWS does not return this value, so do not reference it in other arguments—either leave it unset, configure each instance directly, or ensure it matches the engine_version"
  type        = string
  default     = null
}
variable "neptune_cluster_neptune_subnet_group_name" {
  description = "(Optional) Neptune subnet group to associate with this Neptune instance"
  type        = string
  default     = null
}
variable "neptune_cluster_network_type" {
  description = "(Optional) Network type of the Neptune cluster. Valid values: IPV4, DUAL. Default: IPV4. Specifying DUAL enables dual-stack IPv4/IPv6 connectivity. The Neptune DB subnet group associated with the cluster must be backed by IPv6-capable subnets"
  type        = string
  default     = null
}
variable "neptune_cluster_port" {
  description = "(Optional) Port on which the Neptune accepts connections. Default is 8182"
  type        = number
  default     = null
}
variable "neptune_cluster_preferred_backup_window" {
  description = "(Optional) Daily time range during which automated backups are created if automated backups are enabled using the BackupRetentionPeriod parameter. Time in UTC. Default: A 30-minute window selected at random from an 8-hour block of time per regionE.g., 04:00-09:00"
  type        = string
  default     = null
}
variable "neptune_cluster_preferred_maintenance_window" {
  description = "(Optional) Weekly time range during which system maintenance can occur, in (UTC) e.g., wed:04:00-wed:04:30"
  type        = string
  default     = null
}
variable "neptune_cluster_replication_source_identifier" {
  description = "(Optional) ARN of a source Neptune cluster or Neptune instance if this Neptune cluster is to be created as a Read Replica"
  type        = string
  default     = null
}
variable "neptune_cluster_skip_final_snapshot" {
  description = "(Optional) Whether a final Neptune snapshot is created before the Neptune cluster is deleted. If true is specified, no Neptune snapshot is created. If false is specified, a Neptune snapshot is created before the Neptune cluster is deleted, using the value from final_snapshot_identifier. Default is false"
  type        = bool
  default     = false
}
variable "neptune_cluster_snapshot_identifier" {
  description = "(Optional) Whether or not to create this cluster from a snapshot. You can use either the name or ARN when specifying a Neptune cluster snapshot, or the ARN when specifying a Neptune snapshot. Automated snapshots should not be used for this attribute, unless from a different cluster. Automated snapshots are deleted as part of cluster destruction when the resource is replaced"
  type        = string
  default     = null
}
variable "neptune_cluster_storage_encrypted" {
  description = "(Optional) Whether the Neptune cluster is encrypted. The default is false if not specified"
  type        = bool
  default     = false
}
variable "neptune_cluster_storage_type" {
  description = "(Optional) Storage type associated with the cluster standard/iopt1. Default: standard"
  type        = string
  default     = null
}
variable "neptune_cluster_tags" {
  description = "(Optional) Map of tags to assign to the Neptune cluster"
  type        = map(string)
  default     = {}
}
variable "neptune_cluster_vpc_security_group_ids" {
  description = "(Optional) List of VPC security groups to associate with the Cluster"
  type        = list(string)
  default     = null
}
variable "neptune_cluster_serverless_v2_scaling_configuration" {
  description = "(Optional) If set, create the Neptune cluster as a serverless one"
  type        = list(object({
    min_capacity = optional(number)
    max_capacity = optional(number)
  }))
  default     = []
}
