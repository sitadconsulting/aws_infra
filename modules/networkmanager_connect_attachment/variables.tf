variable "networkmanager_connect_attachment_core_network_id" {
  description = "(Required) ID of a core network where you want to create the attachment"
  type        = string
}
variable "networkmanager_connect_attachment_edge_location" {
  description = "(Required) Region where the edge is located"
  type        = string
}
variable "networkmanager_connect_attachment_routing_policy_label" {
  description = "(Optional) The routing policy label to apply to the Connect attachment for traffic routing decisions. Maximum length of 256 characters. Changing this value will force recreation of the resource"
  type        = string
  default     = null
}
variable "networkmanager_connect_attachment_transport_attachment_id" {
  description = "(Required) ID of the attachment between the two connections"
  type        = string
}
variable "networkmanager_connect_attachment_tags" {
  description = "(Optional) Key-value tags for the attachment"
  type        = map(string)
  default     = {}
}
variable "networkmanager_connect_attachment_options" {
  description = "(Required) Options block"
  type        = list(object({
    protocol = optional(string) 
  }))
}
