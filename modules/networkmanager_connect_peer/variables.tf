variable "networkmanager_connect_peer_connect_attachment_id" {
  description = "(Required) ID of the connection attachment"
  type        = string
}
variable "networkmanager_connect_peer_core_network_address" {
  description = "(Optional) Connect peer core network address"
  type        = string
  default     = null
}
variable "networkmanager_connect_peer_inside_cidr_blocks" {
  description = "(Optional) Inside IP addresses used for BGP peering. Required when the Connect attachment protocol is GRE. See aws_networkmanager_connect_attachment for details"
  type        = list(string)
  default     = null
}
variable "networkmanager_connect_peer_peer_address" {
  description = "(Required) Connect peer address"
  type        = string
}
variable "networkmanager_connect_peer_subnet_arn" {
  description = "(Optional) Subnet ARN for the Connect peer. Required when the Connect attachment protocol is NO_ENCAP. See aws_networkmanager_connect_attachment for details"
  type        = string
  default     = null
}
variable "networkmanager_connect_peer_tags" {
  description = "(Optional) Key-value tags for the attachment"
  type        = map(string)
  default     = {}
}
variable "networkmanager_connect_peer_bgp_options" {
  description = "(Optional) Connect peer BGP options"
  type        = list(object({
    peer_asn = optional(string)
  }))
  default     = []
}
