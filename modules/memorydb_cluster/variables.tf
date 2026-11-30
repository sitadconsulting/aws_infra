variable "memorydb_cluster_acl_name" {
  description = "(Required) Name of the Access Control List to associate with the cluster."
  type        = string
}
variable "memorydb_cluster_auto_minor_version_upgrade" {
  description = "(Optional, Forces new resource) When set to true, the cluster will automatically receive minor engine version upgrades after launch. Defaults to true"
  type        = bool
  default     = true
}
variable "memorydb_cluster_data_tiering" {
  description = "(Optional, Forces new resource) Enables data tiering. This option is not supported by all instance types"
  type        = bool
  default     = null
}
variable "memorydb_cluster_description" {
  description = "(Optional) Description for the cluster. Defaults to \"Managed by Terraform\""
  type        = string
  default     = null
}
variable "memorydb_cluster_engine" {
  description = "(Optional) Engine that will run on your nodes. Supported values are redis and valkey"
  type        = string
  default     = null
}
variable "memorydb_cluster_engine_version" {
  description = "(Optional) Version number of the engine to be used for the cluster. Downgrades are not supported"
  type        = string
  default     = null
}
variable "memorydb_cluster_final_snapshot_name" {
  description = "(Optional) Name of the final cluster snapshot to be created when this resource is deleted. If omitted, no final snapshot will be made"
  type        = string 
  default     = null
}
variable "memorydb_cluster_ip_discovery" {
  description = "(Optional) Mechanism that the cluster uses to discover IP addresses. Valid values are ipv4 and ipv6. Defaults to ipv4. To specify ipv6, network_type must be ipv6 or dual_stack"
  type        = string
  default     = null
}
variable "memorydb_cluster_kms_key_arn" {
  description = "(Optional, Forces new resource) ARN of the KMS key used to encrypt the cluster at rest"
  type        = string
  default     = null
}
variable "memorydb_cluster_maintenance_window" {
  description = "(Optional) Weekly time range during which maintenance on the cluster is performed. Specify as a range in the format ddd:hh24:mi-ddd:hh24:mi (24H Clock UTC). The minimum maintenance window is a 60 minute period. Example: sun:23:00-mon:01:30"
  type        = string
  default     = null
}
variable "memorydb_cluster_multi_region_cluster_name" {
  description = "(Optional) Multi region cluster identifier specified on aws_memorydb_multi_region_cluster"
  type        = string
  default     = null
}
variable "memorydb_cluster_name" {
  description = "(Optional, Forces new resource) Name of the cluster. If omitted, Terraform will assign a random, unique name. Conflicts with name_prefix"
  type        = string
  default     = null
}
variable "memorydb_cluster_name_prefix" {
  description = "(Optional, Forces new resource) Creates a unique name beginning with the specified prefix. Conflicts with name"
  type        = string
  default     = null
}
variable "memorydb_cluster_network_type" {
  description = "(Optional, Force new resource) IP address type for the cluster. Valid values are ipv4, ipv6 and dual_stack. Defaults to ipv4"
  type        = string
  default     = null
}
variable "memorydb_cluster_node_type" {
  description = "(Required) Compute and memory capacity of the nodes in the cluster"
  type        = string
}
variable "memorydb_cluster_num_replicas_per_shard" {
  description = "(Optional) Number of replicas to apply to each shard, up to a maximum of 5. Defaults to 1 (i.e. 2 nodes per shard)"
  type        = number
  default     = null
}
variable "memorydb_cluster_num_shards" {
  description = "(Optional) Number of shards in the cluster. Defaults to 1"
  type        = number
  default     = null
}
variable "memorydb_cluster_parameter_group_name" {
  description = "(Optional) Name of the parameter group associated with the cluster"
  type        = string
  default     = null
}
variable "memorydb_cluster_port" {
  description = "(Optional, Forces new resource) Port number on which each of the nodes accepts connections. Defaults to 6379"
  type        = number
  default     = null
}
variable "memorydb_cluster_security_group_ids" {
  description = "(Optional) Set of VPC Security Group ID-s to associate with this cluster"
  type        = list(string)
  default     = null
}
variable "memorydb_cluster_snapshot_arns" {
  description = "(Optional, Forces new resource) List of ARN-s that uniquely identify RDB snapshot files stored in S3. The snapshot files will be used to populate the new cluster. Object names in the ARN-s cannot contain any commas"
  type        = list(string)
  default     = null
}
variable "memorydb_cluster_snapshot_name" {
  description = "(Optional, Forces new resource) Name of a snapshot from which to restore data into the new cluster"
  type        = string
  default     = null
}
variable "memorydb_cluster_snapshot_retention_limit" {
  description = "(Optional) Number of days for which MemoryDB retains automatic snapshots before deleting them. When set to 0, automatic backups are disabled. Defaults to 0"
  type        = number
  default     = null
}
variable "memorydb_cluster_snapshot_window" {
  description = "(Optional) Daily time range (in UTC) during which MemoryDB begins taking a daily snapshot of your shard. Example: 05:00-09:00"
  type        = string
  default     = null
}
variable "memorydb_cluster_sns_topic_arn" {
  description = "(Optional) ARN of the SNS topic to which cluster notifications are sent"
  type        = string
  default     = null
}
variable "memorydb_cluster_subnet_group_name" {
  description = "(Optional, Forces new resource) Name of the subnet group to be used for the cluster. Defaults to a subnet group consisting of default VPC subnets"
  type        = string
  default     = null
}
variable "memorydb_cluster_tags" {
  description = "(Optional) Map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
variable "memorydb_cluster_tls_enabled" {
  description = "(Optional, Forces new resource) Whether to enable in-transit encryption on the cluster. When set to false, the acl_name must be open-access. Defaults to true"
  type        = bool
  default     = true
}
