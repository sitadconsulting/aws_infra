variable "neptune_cluster_parameter_group_description" {
  description = "(Optional) The description of the neptune cluster parameter group. Defaults to \"Managed by Terraform\""
  type        = string
  default     = null
}
variable "neptune_cluster_parameter_group_family" {
  description = "(Required) The family of the neptune cluster parameter group"
  type        = string
}
variable "neptune_cluster_parameter_group_name" {
  description = "(Optional, Forces new resource) The name of the neptune cluster parameter group. If omitted, Terraform will assign a random, unique name"
  type        = string
  default     = null
}
variable "neptune_cluster_parameter_group_name_prefix" {
  description = "(Optional, Forces new resource) Creates a unique name beginning with the specified prefix. Conflicts with name"
  type        = string
  default     = null
}
variable "neptune_cluster_parameter_group_tags" {
  description = "(Optional) A map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
variable "neptune_cluster_parameter_group_parameter" {
  description = "(Optional) A list of neptune parameters to apply"
  type        = list(object({
    apply_method = optional(string)
    name         = string
    value        = string
  }))
  default     = []
}
