variable "networkfirewall_container_association_container_association_name" {
  description = "(Required) Name of the container association. You can't change the name after creation. Must be between 1 and 128 characters and contain only alphanumeric characters and hyphens"
  type        = string
}
variable "networkfirewall_container_association_description" {
  description = "(Optional) Description of the container association"
  type        = string
  default     = null
}
variable "networkfirewall_container_association_tags" {
  description = "(Optional) Map of resource tags to associate with the resource"
  type        = map(string)
  default     = {}
}
variable "networkfirewall_container_association_type" {
  description = "(Required) Container orchestration platform for the clusters in this association. Valid values: ECS, EKS. You can't change the type after creation"
  type        = string
}
variable "networkfirewall_container_association_container_monitoring_configuration" {
  description = "(Required) One or more monitoring configurations, up to 5"
  type        = list(object({
    cluster_arn      = string
    attribute_filter = optional(list(object({
      key   = string
      value = string
    })), [])
  }))
}
