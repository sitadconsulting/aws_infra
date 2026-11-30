variable "memorydb_acl_name" {
  description = "(Optional, Forces new resource) Name of the ACL. If omitted, Terraform will assign a random, unique name. Conflicts with name_prefix"
  type        = string
  default     = null
}
variable "memorydb_acl_name_prefix" {
  description = "(Optional, Forces new resource) Creates a unique name beginning with the specified prefix. Conflicts with name"
  type        = string
  default     = null
}
variable "memorydb_acl_tags" {
  description = "(Optional) Map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
variable "memorydb_acl_user_names" {
  description = "(Optional) Set of MemoryDB user names to be included in this ACL"
  type        = list(string)
  default     = null
}
