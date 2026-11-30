variable "memorydb_multi_region_cluster_description" {
  description = "(Optional) Description for the multi-region cluster"
  type        = string
  default     = null
}
variable "memorydb_multi_region_cluster_engine" {
  description = "(Optional) Name of the engine to be used for the multi-region cluster. Valid values are redis and valkey"
  type        = string
  default     = null
}
variable "memorydb_multi_region_cluster_engine_version" {
  description = "(Optional) Version of the engine to be used for the multi-region cluster. Downgrades are not supported"
  type        = string
  default     = null
}
variable "memorydb_multi_region_cluster_multi_region_cluster_name_suffix" {
  description = "(Required, Forces new resource) Suffix to be added to the multi-region cluster name. An AWS generated prefix is automatically applied to the multi-region cluster name when it is created"
  type        = string
}
variable "memorydb_multi_region_cluster_multi_region_parameter_group_name" {
  description = "(Optional) Name of the multi-region parameter group to be associated with the cluster"
  type        = string
  default     = null
}
variable "memorydb_multi_region_cluster_node_type" {
  description = "(Required) Node type to be used for the multi-region cluster"
  type        = string
}
variable "memorydb_multi_region_cluster_num_shards" {
  description = "(Optional) Number of shards for the multi-region cluster"
  type        = number
  default     = null
}
variable "memorydb_multi_region_cluster_tags" {
  description = "(Optional) Map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
variable "memorydb_multi_region_cluster_tls_enabled" {
  description = "(Optional, Forces new resource) Whether to enable in-transit encryption on the cluster"
  type        = bool
  default     = null
}
variable "memorydb_multi_region_cluster_update_strategy" {
  description = "(Optional) Strategy to use for the multi-region cluster update. Valid values are coordinated and uncoordinated"
  type        = string
  default     = null
}
