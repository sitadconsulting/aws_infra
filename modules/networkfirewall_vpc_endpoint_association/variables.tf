variable "networkfirewall_vpc_endpoint_association_description" {
  description = "(Optional) - A description of the VPC endpoint association"
  type        = string
  default     = null
}
variable "networkfirewall_vpc_endpoint_association_firewall_arn" {
  description = "(Required) - The ARN that identifies the firewall"
  type        = string
}
variable "networkfirewall_vpc_endpoint_association_tags" {
  description = "(Optional) Map of resource tags to associate with the resource"
  type        = map(string)
  default     = {}
}
variable "networkfirewall_vpc_endpoint_association_vpc_id" {
  description = "(Required) - The unique identifier of the VPC for the endpoint association"
  type        = string
}
variable "networkfirewall_vpc_endpoint_association_subnet_mapping" {
  description = "(Required) - The ID for a subnet that's used in an association with a firewall"
  type        = list(object({
    ip_address_type = optional(string)
    subnet_id       = string
  }))
}
