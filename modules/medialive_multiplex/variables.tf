variable "medialive_multiplex_availability_zones" {
  description = "(Required) List of availability zones. You must specify exactly two"
  type        = list(string)
}
variable "medialive_multiplex_name" {
  description = "(Required) name of Multiplex"
  type        = string
}
variable "medialive_multiplex_start_multiplex" {
  description = "(Optional) Whether to start the Multiplex. Defaults to false"
  type        = bool
  default     = null
}
variable "medialive_multiplex_tags" {
  description = "(Optional) Map of tags to assign to the Multiplex"
  type        = map(string)
  default     = {}
}
variable "medialive_multiplex_multiplex_settings" {
  description = "(Required) Multiplex settings"
  type        = list(object({
    maximum_video_buffer_delay_milliseconds = optional(number)
    transport_stream_bitrate                = number
    transport_stream_id                     = number
    transport_stream_reserved_bitrate       = optional(number)
  }))
}
