variable "networkmanager_vpc_attachment_core_network_id" {
  description = "(Required) ID of a core network for the VPC attachment"
  type        = string
}
variable "networkmanager_vpc_attachment_routing_policy_label" {
  description = "(Optional) The routing policy label to apply to the VPC attachment for traffic routing decisions. Maximum length of 256 characters"
  type        = string
  default     = null
}
variable "networkmanager_vpc_attachment_subnet_arns" {
  description = "(Required) Subnet ARNs of the VPC attachment"
  type        = list(string)
}
variable "networkmanager_vpc_attachment_tags" {
  description = "(Optional) Key-value tags for the attachment"
  type        = map(string)
  default     = {}
}
variable "networkmanager_vpc_attachment_vpc_arn" {
  description = "(Required) ARN of the VPC"
  type        = string
}
variable "networkmanager_vpc_attachment_options" {
  description = "(Optional) Options for the VPC attachment"
  type        = list(object({
    appliance_mode_support             = optional(bool)
    dns_support                        = optional(bool)
    ipv6_support                       = optional(bool)
    security_group_referencing_support = optional(bool)
  }))
  default     = []
}
