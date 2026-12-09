variable "controltower_landing_zone_manifest_json" {
  description = "(Required) The manifest JSON file is a text file that describes your AWS resources"
  type        = string
}
variable "controltower_landing_zone_remediation_types" {
  description = "(Optional) Specifies list of remediation actions to apply. Currently only supports the INHERITANCE_DRIFT value"
  type        = string
  default     = null
}
variable "controltower_landing_zone_version" {
  description = "(Required) The landing zone version"
  type        = string
}
variable "controltower_landing_zone_tags" {
  description = "(Optional) Tags to apply to the landing zone"
  type        = map(string)
  default     = {}
}
