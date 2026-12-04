variable "organizations_organizational_unit_name" {
  description = "(Required) Name for the organizational unit"
  type        = string
}
variable "organizations_organizational_unit_parent_id" {
  description = "(Required) ID of the parent organizational unit, which may be the root"
  type        = string
}
variable "organizations_organizational_unit_tags" {
  description = "(Optional) Key-value map of resource tags"
  type        = map(string)
  default     = {}
}
