variable "medialive_multiplex_program_multiplex_id" {
  description = "(Required) Multiplex ID"
  type        = string
}
variable "medialive_multiplex_program_program_name" {
  description = "(Required) Unique program name"
  type        = string
}
variable "medialive_multiplex_program_multiplex_program_settings" {
  description = "(Required) MultiplexProgram settings"
  type        = list(object({
    preferred_channel_pipeline = string
    program_number             = number
    service_descriptor         = optional(list(object({
      provider_name = string
      service_name  = string
    })), [])
    video_settings             = optional(list(object({
      constant_bitrate = optional(number)
      statmux_settings = optional(list(object({
        maximum_bitrate = optional(number)
        minimum_bitrate = optional(number)
        priority        = optional(number)
      })), [])
    })), [])
  }))
}
