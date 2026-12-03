variable "opensearch_package_engine_version" {
  description = "(Optional, Forces new resources) Engine version that the package is compatible with. This argument is required and only valid when package_type is ZIP-PLUGIN. Format: OpenSearch_X.Y or Elasticsearch_X.Y, where X and Y are the major and minor version numbers, respectively"
  type        = string
  default     = null
}
variable "opensearch_package_package_description" {
  description = "(Optional, Forces new resource) Description of the package"
  type        = string
  default     = null
}
variable "opensearch_package_package_name" {
  description = "(Required, Forces new resource) Unique name for the package"
  type        = string
}
variable "opensearch_package_package_type" {
  description = "(Required, Forces new resource) The type of package. Valid values are TXT-DICTIONARY, ZIP-PLUGIN, PACKAGE-LICENSE and PACKAGE-CONFIG"
  type        = string
}
variable "opensearch_package_package_source" {
  description = "(Required, Forces new resource) Configuration block for the package source options"
  type        = list(object({
    s3_bucket_name = string
    s3_key         = string
  }))
  default     = []
}
