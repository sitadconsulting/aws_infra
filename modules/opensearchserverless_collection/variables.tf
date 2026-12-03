variable "opensearchserverless_collection_collection_group_name" {
  description = "(Optional, Forces new resource) Name of the collection group to associate with this collection"
  type        = string
  default     = null
}
variable "opensearchserverless_collection_description" {
  description = "(Optional) Description of the collection"
  type        = string
  default     = null
}
variable "opensearchserverless_collection_name" {
  description = "(Required) Name of the collection"
  type        = string
}
variable "opensearchserverless_collection_standby_replicas" {
  description = "(Optional) Whether standby replicas should be used for a collection. One of ENABLED or DISABLED. Defaults to ENABLED"
  type        = string
  default     = null
}
variable "opensearchserverless_collection_tags" {
  description = "(Optional) Map of tags assigned to the resource"
  type        = map(string)
  default     = {}
}
variable "opensearchserverless_collection_type" {
  description = "(Optional) Type of collection. One of SEARCH, TIMESERIES, or VECTORSEARCH. Defaults to TIMESERIES"
  type        = string
  default     = null
}
variable "opensearchserverless_collection_encryption_config" {
  descripttion = "(Optional, Forces new resource) Configuration block for direct collection encryption settings"
  type         = list(object({
    aws_owned_key = optional(bool)
    kms_key_arn   = optional(string)
  }))
  default      = []
}
variable "opensearchserverless_collection_vector_options" {
  descripttion = "(Optional) Configuration block for vector search options. Only valid when type is VECTORSEARCH"
  type         = list(object({
    serverless_vector_acceleration = string
  }))
  default      = []
}
