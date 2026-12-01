variable "networkmanager_customer_gateway_association_customer_gateway_arn" {
  description = "(Required) ARN of the customer gateway"
  type        = string
}
variable "networkmanager_customer_gateway_association_device_id" {
  description = "(Required) ID of the device"
  type        = string
}
variable "networkmanager_customer_gateway_association_global_network_id" {
  description = "(Required) ID of the global network"
  type        =
}
variable "networkmanager_customer_gateway_association_link_id" {
  description = "(Optional) ID of the link"
  type        = string
  default     = null
}
