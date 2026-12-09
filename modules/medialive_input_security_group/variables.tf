variable "medialive_input_security_group_tags" {
  description = "(Optional) Map of tags assigned to the resource"
  type        = map(string)
  default     = {}
}
variable "medialive_input_security_group_whitelist_rules" {
  description = "(Required) Whitelist rules"
  type        = list(object({
    cidr = string
  }))
}
