variable "neptune_cluster_endpoint_cluster_identifier" {
  description = "(Required, Forces new resources) The DB cluster identifier of the DB cluster associated with the endpoint"
  type        = string
}
variable "neptune_cluster_endpoint_cluster_endpoint_identifier" {
  description = "(Required, Forces new resources) The identifier of the endpoint"
  type        = string
}
variable "neptune_cluster_endpoint_endpoint_type" {
  description = "(Required) The type of the endpoint. One of: READER, WRITER, ANY"
  type        = string
}
variable "neptune_cluster_endpoint_excluded_members" {
  description = "(Optional) List of DB instance identifiers that aren't part of the custom endpoint group. All other eligible instances are reachable through the custom endpoint. Only relevant if the list of static members is empty"
  type        = list(string)
  default     = null
}
variable "neptune_cluster_endpoint_static_members" {
  description = "(Optional) List of DB instance identifiers that are part of the custom endpoint group"
  type        = list(string)
  default     = null
}
variable "neptune_cluster_endpoint_tags" {
  description = "(Optional) A map of tags to assign to the Neptune cluster"
  type        = map(string)
  default     = {}
}
