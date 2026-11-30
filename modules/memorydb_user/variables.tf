variable "memorydb_user_access_string" {
  description = "(Required) Access permissions string used for this user"
  type        = string
}
variable "memorydb_user_user_name" {
  description = "(Required, Forces new resource) Name of the MemoryDB user. Up to 40 characters"
  type        = string
}
variable "memorydb_user_tags" {
  description = "(Optional) Map of tags to assign"
  type        = map(string)
  default     = {}
}
variable "memorydb_user_authentication_mode" {
  description = "(Required) Authentication properties for the user"
  type        = list(object({
    passwords = optional(list(string))
    type      = string
  }))
}
