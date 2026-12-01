variable "networkmanager_attachment_routing_policy_label_attachment_id" {
  description = "(Required, Forces new resource) The ID of the attachment to apply the routing policy label to"
  type        = string
}
variable "networkmanager_attachment_routing_policy_label_core_network_id" {
  description = "(Required, Forces new resource) The ID of the core network containing the attachment"
  type        = string
}
variable "networkmanager_attachment_routing_policy_label_routing_policy_label" {
  description = "(Required, Forces new resource) The routing policy label to apply to the attachment"
  type        = string
}
