variable "organizations_resource_policy_content" {
  description = "(Required) Content for the resource policy. The text must be correctly formatted JSON that complies with the syntax for the resource policy's type"
  type        = string
}
variable "organizations_resource_policy_tags" {
  description = "(Optional) Key-value map of resource tags"
  type        = map(string)
  default     = {}
}
