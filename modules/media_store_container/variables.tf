variable "media_store_container_name" {
  description = "(Required) Name of the container. Must contain alphanumeric characters or underscores"
  type        = string
}
variable "media_store_container_tags" {
  description = "(Optional) Map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
