variable "networkmanager_transit_gateway_peering_core_network_id" {
  description = "(Required) ID of a core network"
  type        = string
}
variable "networkmanager_transit_gateway_peering_transit_gateway_arn" {
  description = "(Required) ARN of the transit gateway for the peering request"
  type        = string
}
variable "networkmanager_transit_gateway_peering_tags" {
  description = "(Optional) Key-value tags for the peering"
  type        = map(string)
  default     = {}
}
