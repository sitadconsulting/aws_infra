variable "medialive_input_input_security_groups" {
  description = "(Optional) List of input security groups"
  type        = list(string)
  default     = null
}
variable "medialive_input_name" {
  description = "(Required) Name of the input"
  type        = string
}
variable "medialive_input_role_arn" {
  description = "(Optional) ARN of the role this input assumes during and after creation"
  type        = string
  default     = null
}
variable "medialive_input_tags" {
  description = "(Optional) Map of tags to assign to the Input"
  type        = map(string)
  default     = {}
}
variable "medialive_input_type" {
  description = "(Required) Type of input that AWS Elemental MediaLive supports"
  type        = string
}
variable "medialive_input_destinations" {
  description = "(Optional) Destination settings for PUSH type inputs"
  type        = list(object({
    stream_name = string
  }))
  default     = []
}
variable "medialive_input_input_devices" {
  description = "(Optional) Settings for the devices"
  type        = list(object({
    id = string
  }))
  default     = []
}
variable "medialive_input_media_connect_flows" {
  description = "(Optional) MediaConnect Flows"
  type        = list(object({
    flow_arn = string
  }))
  default     = []
}
variable "medialive_input_sources" {
  description = "(Optional) Source URLs for a PULL-type input"
  type        = list(object({
    password_param = string
    url            = string
    username       = string
  }))
  default     = []
}
variable "medialive_input_vpc" {
  description = "(Optional) Settings for a private VPC Input"
  type        = list(object({
    security_group_ids = optional(list(string))
    subnet_ids         = list(string)
  }))
  default     = []
}
