variable "networkmanager_connection_connected_device_id" {
  description = "(Required) ID of the second device in the connection"
  type        = string
}
variable "networkmanager_connection_connected_link_id" {
  description = "(Optional) ID of the link for the second device"
  type        = string
  default     = null
}
variable "networkmanager_connection_description" {
  description = "(Optional) Description of the connection"
  type        = string
  default     = null
}
variable "networkmanager_connection_device_id" {
  description = "(Required) ID of the first device in the connection"
  type        = string
}
variable "networkmanager_connection_global_network_id" {
  description = "(Required) ID of the global network"
  type        = string
}
variable "networkmanager_connection_link_id" {
  description = "(Optional) ID of the link for the first device"
  type        = string
  default     = null
}
variable "networkmanager_connection_tags" {
  description = "(Optional) Key-value tags for the connection"
  type        = map(string)
  default     = {}
}
