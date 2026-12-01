variable "networkmanager_transit_gateway_registration_global_network_id" {
  description = "(Required) ID of the Global Network to register to"
  type        = string
}
variable "networkmanager_transit_gateway_registration_transit_gateway_arn" {
  description = "(Required) ARN of the Transit Gateway to register"
  type        = string
}
