variable "memorydb_snapshot_cluster_name" {
  description = "(Required, Forces new resource) Name of the MemoryDB cluster to take a snapshot of"
  type        = string
}
variable "memorydb_snapshot_kms_key_arn" {
  description = "(Optional, Forces new resource) ARN of the KMS key used to encrypt the snapshot at rest"
  type        = string
  default     = null
}
variable "memorydb_snapshot_name" {
  description = "(Optional, Forces new resource) Name of the snapshot. If omitted, Terraform will assign a random, unique name. Conflicts with name_prefix"
  type        = string
  default     = null
}
variable "memorydb_snapshot_name_prefix" {
  description = "(Optional, Forces new resource) Creates a unique name beginning with the specified prefix. Conflicts with name"
  type        = string
  default     = null
}
variable "memorydb_snapshot_tags" {
  description = "(Optional) Map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
