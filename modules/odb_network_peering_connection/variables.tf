variable "odb_network_peering_connection_display_name" {
  description = "(Required) Display name of the ODB network peering connection. Changing this will force Terraform to create a new resource"
  type        = string
}
variable "odb_network_peering_connection_odb_network_arn" {
  description = "(Optional) ARN of the ODB network that initiates the peering connection. Changing this will force Terraform to create a new resource. Either odb_network_id or odb_network_arn should be used"
  type        = string
  default     = null
}
variable "odb_network_peering_connection_odb_network_id" {
  description = "(Optional) Unique identifier of the ODB network that initiates the peering connection. A sample ID is odbpcx-abcdefgh12345678. Changing this will force Terraform to create a new resource"
  type        = string
  default     = null
}
variable "odb_network_peering_connection_peer_network_cidrs" {
  description = "(Optional) Set of peer network CIDRs. Adding or removing CIDRs is only supported during an update; during create the value is computed by the service"
  type        = list(string)
  default     = null
}
variable "odb_network_peering_connection_peer_network_id" {
  description = "(Required) Unique identifier of the ODB peering connection. Changing this will force Terraform to create a new resource. Either odb_network_id or odb_network_arn should be used"
  type        = string
}
variable "odb_network_peering_connection_tags" {
  description = "(Optional) Map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
