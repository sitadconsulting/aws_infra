variable "networkmanager_attachment_accepter_attachment_id" {
  description = "(Required) ID of the attachment"
  type        = string
}
variable "networkmanager_attachment_accepter_attachment_type" {
  description = "(Required) Type of attachment. Valid values: CONNECT, DIRECT_CONNECT_GATEWAY, SITE_TO_SITE_VPN, TRANSIT_GATEWAY_ROUTE_TABLE, VPC"
  type        = string
}
