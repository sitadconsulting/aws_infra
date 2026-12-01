variable "networkmanager_core_network_policy_attachment_core_network_id" {
  description = "(Required) ID of the core network that a policy will be attached to and made LIVE"
  type        = string
}
variable "networkmanager_core_network_policy_attachment_policy_document" {
  description = "(Required) Policy document for creating a core network. Note that updating this argument will result in the new policy document version being set as the LATEST and LIVE policy document"
  type        = string
}
