variable "memorydb_parameter_group_description" {
  description = "(Optional, Forces new resource) Description for the parameter group. Defaults to \"Managed by Terraform\""
  type        = string
  default     = null
}
variable "memorydb_parameter_group_family" {
  description = "(Required, Forces new resource) Engine version that the parameter group can be used with"
  type        = string
}
variable "memorydb_parameter_group_name" {
  description = "(Optional, Forces new resource) Name of the parameter group. If omitted, Terraform will assign a random, unique name. Conflicts with name_prefix"
  type        = string
  default     = null
}
variable "memorydb_parameter_group_name_prefix" {
  description = "Optional, Forces new resource) Creates a unique name beginning with the specified prefix. Conflicts with name"
  type        = string
  default     = null
}
variable "memorydb_parameter_group_tags" {
  description = "(Optional) Map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
variable "memorydb_parameter_group_parameter" {
  description = "(Optional) Set of MemoryDB parameters to apply. Any parameters not specified will fall back to their family defaults"
  type        = list(object({
    name  = string
    value = string
  }))
  default     = []
}
