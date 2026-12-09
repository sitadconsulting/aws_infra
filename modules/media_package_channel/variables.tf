variable "media_package_channel_channel_id" {
  description = "(Required) Unique identifier describing the channel"
  type        = string
}
variable "media_package_channel_description" {
  description = "(Optional) Description of the channel"
  type        = string
  default     = null
}
variable "media_package_channel_tags" {
  description = "(Optional) Map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
