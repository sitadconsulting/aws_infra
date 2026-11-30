variable "networkfirewall_firewall_availability_zone_change_protection" {
  description = "(Optional) A setting indicating whether the firewall is protected against changes to its Availability Zone configuration. When set to true, you must first disable this protection before adding or removing Availability Zones"
  type        = bool
  default     = null
}
variable "networkfirewall_firewall_delete_protection" {
  description = "(Optional) A flag indicating whether the firewall is protected against deletion. Use this setting to protect against accidentally deleting a firewall that is in use. Defaults to false"
  type        = bool
  default     = true
}
variable "networkfirewall_firewall_description" {
  description = "(Optional) A friendly description of the firewall"
  type        = string
  default     = null
}
variable "networkfirewall_firewall_enabled_analysis_types" {
  description = "(Optional) Set of types for which to collect analysis metrics. Valid values: TLS_SNI, HTTP_HOST. Defaults to []"
  type        = list(string)
  default     = null
}
variable "networkfirewall_firewall_firewall_policy_arn" {
  description = "(Required) ARN of the VPC Firewall policy"
  type        = string
}
variable "networkfirewall_firewall_firewall_policy_change_protection" {
  description = "(Optional) A flag indicating whether the firewall is protected against a change to the firewall policy association. Use this setting to protect against accidentally modifying the firewall policy for a firewall that is in use. Defaults to false"
  type        = bool
  default     = true
}
variable "networkfirewall_firewall_name" {
  description = "(Required, Forces new resource) A friendly name of the firewall"
  type        = string
}
variable "networkfirewall_firewall_subnet_change_protection" {
  description = "(Optional) A flag indicating whether the firewall is protected against changes to the subnet associations. Use this setting to protect against accidentally modifying the subnet associations for a firewall that is in use. Defaults to false"
  type        = bool
  default     = true
}
variable "networkfirewall_firewall_tags" {
  description = "(Optional) Map of resource tags to associate with the resource"
  type        = map(string)
  default     = {}
}
variable "networkfirewall_firewall_transit_gateway_id" {
  description = "(Optional, Forces new resource). Required when creating a transit gateway-attached firewall. The unique identifier of the transit gateway to attach to this firewall. You can provide either a transit gateway from your account or one that has been shared with you through AWS Resource Access Manager"
  type        = string
  default     = null
}
variable "networkfirewall_firewall_vpc_id" {
  description = "(Optional, Forces new resource) Required when creating a VPC attached firewall. The unique identifier of the VPC where AWS Network Firewall should create the firewall"
  type        = string
  default     = null
}
variable "networkfirewall_firewall_availability_zone_mapping" {
  description = "(Optional) Required when creating a transit gateway-attached firewall. Set of configuration blocks describing the availability zones where you want to create firewall endpoints for a transit gateway-attached firewall"
  type        = list(object({
    availability_zone_id = string
  }))
  default     = []
}
variable "networkfirewall_firewall_encryption_configuration" {
  description = "(Optional) KMS encryption configuration settings"
  type        = list(object({
    key_id = optional(string)
    type   = string
  }))
  default     = []
}
variable "networkfirewall_firewall_subnet_mapping" {
  description = "(Optional) Required when creating a VPC attached firewall. Set of configuration blocks describing the public subnets. Each subnet must belong to a different Availability Zone in the VPC. AWS Network Firewall creates a firewall endpoint in each subnet"
  type        = list(object({
    ip_address_type = optional(string)
    subnet_id       = string
  }))
  default     = []
}
