variable "controltower_control_control_identifier" {
  description = "(Required) The ARN of the control. Only Strongly recommended and Elective controls are permitted, with the exception of the Region deny guardrail"
  type        = string
}
variable "controltower_control_target_identifier" {
  description = "(Required) The ARN of the organizational unit"
  type        = string
}
variable "controltower_control_parameters" {
  description = "(Optional) Parameter values which are specified to configure the control when you enable it"
  type        = list(object({
    key   = string
    value = string
  }))
  default     = []
}
