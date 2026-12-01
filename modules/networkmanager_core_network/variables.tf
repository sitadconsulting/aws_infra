variable "networkmanager_core_network_base_policy_document" {
  description = "(Optional, conflicts with base_policy_regions) Sets the base policy document for the core network"
  type        = string
  default     = null
}
variable "networkmanager_core_network_base_policy_regions" {
  description = "(Optional, conflicts with base_policy_document) List of regions to add to the base policy. The base policy created by setting the create_base_policy argument to true requires one or more regions to be set in the edge-locations, location key. If base_policy_regions is not specified, the region used in the base policy defaults to the region specified in the provider block"
  type        = list(string)
  default     = null
}
variable "networkmanager_core_network_create_base_policy" {
  description = "(Optional) Whether to create a base policy when a core network is created or updated. A base policy is created and set to LIVE to allow attachments to the core network (e.g. VPC Attachments) before applying a policy document provided using the aws_networkmanager_core_network_policy_attachment resource. This base policy is needed if your core network does not have any LIVE policies and your policy document has static routes pointing to VPC attachments and you want to attach your VPCs to the core network before applying the desired policy document. Valid values are true or false"
  type        = bool
  default     = null
}
variable "networkmanager_core_network_description" {
  description = "(Optional) Description of the Core Network"
  type        = string
  default     = null
}
variable "networkmanager_core_network_global_network_id" {
  description = "(Required) ID of the global network that a core network will be a part of"
  type        = string
}
variable "networkmanager_core_network_tags" {
  description = "(Optional) Key-value tags for the Core Network"
  type        = map(string)
  default     = {}
}
