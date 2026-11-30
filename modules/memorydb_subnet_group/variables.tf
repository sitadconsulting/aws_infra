variable "memorydb_subnet_group_description" {
  description = "(Optional) Description for the subnet group. Defaults to \"Managed by Terraform\""
  type        = string
  default     = null
}
variable "memorydb_subnet_group_name" {
  description = "(Optional, Forces new resource) Name of the subnet group. If omitted, Terraform will assign a random, unique name. Conflicts with name_prefix"
  type        = string
  default     = null
}
variable "memorydb_subnet_group_name_prefix" {
  description = "(Optional, Forces new resource) Creates a unique name beginning with the specified prefix. Conflicts with name"
  type        = string
  default     = null
}
variable "memorydb_subnet_group_subnet_ids" {
  description = "(Required) Set of VPC Subnet ID-s for the subnet group. At least one subnet must be provided"
  type        = list(string)
}
variable "memorydb_subnet_group_tags" {
  description = "(Optional) Map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
