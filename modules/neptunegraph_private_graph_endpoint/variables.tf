variable "neptunegraph_private_graph_endpoint_graph_identifier" {
  description = "(Required) Unique identifier of the Neptune Analytics graph"
  type        = string
}
variable "neptunegraph_private_graph_endpoint_subnet_ids" {
  description = "(Optional) Subnets in which private graph endpoint ENIs are created"
  type        = list(string)
  default     = null
}
variable "neptunegraph_private_graph_endpoint_vpc_id" {
  description = "(Required) VPC in which the private graph endpoint needs to be created"
  type        = string
}
variable "neptunegraph_private_graph_endpoint_vpc_security_group_ids" {
  description = "(Optional) Security groups to be attached to the private graph endpoint. The Neptune Analytics API does not return this value, so Terraform cannot detect drift or repopulate it on import; the value present at creation persists in state until changed in configuration"
  type        = list(string)
  default     = null
}
