variable "networkmanager_site_to_site_vpn_attachment_core_network_id" {
  description = "(Required) ID of a core network for the VPN attachment"
  type        = string
}
variable "networkmanager_site_to_site_vpn_attachment_vpn_connection_arn" {
  description = "(Required) ARN of the site-to-site VPN connection"
  type        = string
}
variable "networkmanager_site_to_site_vpn_attachment_routing_policy_label" {
  description = "(Optional) The routing policy label to apply to the Site-to-Site VPN attachment for traffic routing decisions. Maximum length of 256 characters. Changing this value will force recreation of the resource"
  type        = string
  default     = null
}
variable "networkmanager_site_to_site_vpn_attachment_tags" {
  description = "(Optional) Key-value tags for the attachment"
  type        = map(string)
  default     = {}
}
