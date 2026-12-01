variable "networkmanager_transit_gateway_route_table_attachment_peering_id" {
  description = "(Required) ID of the peer for the attachment"
  type        = string
}
variable "networkmanager_transit_gateway_route_table_attachment_routing_policy_label" {
  description = "(Optional) The routing policy label to apply to the Transit Gateway route table attachment for traffic routing decisions. Maximum length of 256 characters. Changing this value will force recreation of the resource"
  type        = string
  default     = null
}
variable "networkmanager_transit_gateway_route_table_attachment_tags" {
  description = "(Optional) Key-value tags for the attachment"
  type        = map(string)
  default     = {}
}
variable "networkmanager_transit_gateway_route_table_attachment_transit_gateway_route_table_arn" {
  description = "(Required) ARN of the transit gateway route table for the attachment"
  type        = string
}
