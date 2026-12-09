variable "controltower_baseline_baseline_identifier" {
  description = "(Required) The ARN of the baseline to be enabled"
  type        = string
}
variable "controltower_baseline_baseline_version" {
  description = "(Required) The version of the baseline to be enabled"
  type        = string
}
variable "controltower_baseline_tags" {
  description = "(Optional) Tags to apply to the landing zone"
  type        = map(string)
  default     = {}
}
variable "controltower_baseline_target_identifier" {
  description = "(Required) The ARN of the target on which the baseline will be enabled. Only OUs are supported as targets"
  type        = string
}
variable "controltower_baseline_parameters" {
  description = "(Optional) A list of key-value objects that specify enablement parameters, where key is a string and value is a document of any type"
  type        = list(object({
    key   = string
    value = string
  }))
  default     = []
}
