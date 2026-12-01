variable "networkmanager_dx_gateway_attachment_core_network_id" {
  description = "(Required) ID of the Cloud WAN core network to which the Direct Connect gateway attachment should be attached"
  type        = string
}
variable "networkmanager_dx_gateway_attachment_direct_connect_gateway_arn" {
  description = "(Required) ARN of the Direct Connect gateway attachment"
  type        = string
}
variable "networkmanager_dx_gateway_attachment_edge_locations" {
  description = "(Required) One or more core network edge locations to associate with the Direct Connect gateway attachment"
  type        = list(string)
}
variable "networkmanager_dx_gateway_attachment_routing_policy_label" {
  description = "(Optional) The routing policy label to apply to the Direct Connect Gateway attachment for traffic routing decisions. Maximum length of 256 characters. Changing this value will force recreation of the resource"
  type        = string
  default     = null
}
variable "networkmanager_dx_gateway_attachment_tags" {
  description = "(Optional) Key-value tags for the attachment"
  type        = map(string)
  default     = {}
}
