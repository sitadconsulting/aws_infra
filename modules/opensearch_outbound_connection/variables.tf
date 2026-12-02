variable "opensearch_outbound_connection_connection_alias" {
  description = "(Required, Forces new resource) Specifies the connection alias that will be used by the customer for this connection"
  type        = string
}
variable "opensearch_outbound_connection_connection_mode" {
  description = "(Required, Forces new resource) Specifies the connection mode. Accepted values are DIRECT or VPC_ENDPOINT"
  type        = string
}
variable "opensearch_outbound_connection_accept_connection" {
  description = "(Optional, Forces new resource) Accepts the connection"
  type        = bool
  default     = null
}
variable "opensearch_outbound_connection_connection_properties" {
  description = "(Optional, Forces new resource) Configuration block for the outbound connection"
  type        = list(object({
    cross_cluster_search = optional(list(object({
      skip_unavailable = optional(string)
    })), [])
  }))
  default     = []
}
variable "opensearch_outbound_connection_local_domain_info" {
  description = "(Required, Forces new resource) Configuration block for the local Opensearch domain"
  type        = list(object({
    owner_id    = string
    domain_name = string
    region      = string
  }))
}
variable "opensearch_outbound_connection_remote_domain_info" {
  description = "(Required, Forces new resource) Configuration block for the remote Opensearch domain"
  type        = list(object({
    owner_id    = string
    domain_name = string
    region      = string
  }))
}
