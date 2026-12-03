variable "opensearchserverless_collection_group_description" {
  description = "(Optional) Description of the collection group"
  type        = string
  default     = null
}
variable "opensearchserverless_collection_group_generation" {
  description = "(Optional, Forces new resource) Generation of Amazon OpenSearch Serverless for the collection group. Valid values are CLASSIC and NEXTGEN. Default value is CLASSIC"
  type        = string
  default     = null
}
variable "opensearchserverless_collection_group_name" {
  description = "(Required, Forces new resource) Name of the collection group"
  type        = string
}
variable "opensearchserverless_collection_group_standby_replicas" {
  description = "(Required, Forces new resource) Indicates whether standby replicas should be used for collections in this group. Valid values are ENABLED and DISABLED. If generation is set to NEXTGEN, this argument must be set to ENABLED"
  type        = string
}
variable "opensearchserverless_collection_group_tags" {
  description = "(Optional) A map of tags to assign to the collection group"
  type        = map(string)
  default     = {}
}
variable "opensearchserverless_collection_group_capacity_limits" {
  description = "(Optional) Configuration block for the collection group's indexing and search capacity limits"
  type        = list(object({
    max_indexing_capacity_in_ocu = optional(number)
    max_search_capacity_in_ocu   = optional(number)
    min_indexing_capacity_in_ocu = optional(number)
    min_search_capacity_in_ocu   = optional(number)
  }))
  default     = []
}
