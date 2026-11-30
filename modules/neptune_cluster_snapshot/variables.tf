variable "neptune_cluster_snapshot_db_cluster_identifier" {
  description = "(Required) The DB Cluster Identifier from which to take the snapshot"
  type        = string
}
variable "neptune_cluster_snapshot_db_cluster_snapshot_identifier" {
  description = "(Required) The Identifier for the snapshot"
  type        = string
}
