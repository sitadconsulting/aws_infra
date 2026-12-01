variable "networkmanager_prefix_list_association_core_network_id" {
  description = "(Required, Forces new resource) The ID of the core network to associate the prefix list with"
  type        = string
}
variable "networkmanager_prefix_list_association_prefix_list_alias" {
  description = "(Required, Forces new resource) An alias for the prefix list association. This alias can be used to reference the prefix list in the core network policy document. Must start with a letter, be less than 64 characters long, and may only include letters and numbers"
  type        = string
}
variable "networkmanager_prefix_list_association_prefix_list_arn" {
  description = "(Required, Forces new resource) The ARN of the EC2 managed prefix list to associate with the core network"
  type        = string
}
