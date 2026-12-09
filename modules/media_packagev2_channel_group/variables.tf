variable "media_packagev2_channel_group_description" {
  description = "(Optional) Description of the channel group "
  type        = string
  default     = null
}
variable "media_packagev2_channel_group_name" {
  description = "(Required) Unique identifier naming the channel group"
  type        = string
}
variable "media_packagev2_channel_group_tags" {
  description = "(Optional) Map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
