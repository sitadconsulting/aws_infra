variable "networkmanager_transit_gateway_connect_peer_association_device_id" {
  description = "(Required) ID of the device"
  type        = string
}
variable "networkmanager_transit_gateway_connect_peer_association_global_network_id" {
  description = "(Required) ID of the global network"
  type        = string
}
variable "networkmanager_transit_gateway_connect_peer_association_link_id" {
  description = "(Optional) ID of the link"
  type        = string
  default     = null
}
variable "networkmanager_transit_gateway_connect_peer_association_transit_gateway_connect_peer_arn" {
  description = "(Required) ARN of the Connect peer"
  type        = string
}
