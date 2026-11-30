variable "neptunegraph_graph_deletion_protection" {
  description = "(OPtional Boolean, Default: true) Value that indicates whether the Graph has deletion protection enabled. The graph can't be deleted when deletion protection is enabled"
  type        = bool
  default     = true
}
variable "neptunegraph_graph_graph_name" {
  description = "(Optional String, Forces new resource) Contains a user-supplied name for the Graph. If omitted, Terraform will assign a random, unique identifier"
  type        = string
  default     = null
}
variable "neptunegraph_graph_provisioned_memory" {
  description = "(Required Number, Forces new reource) The provisioned memory-optimized Neptune Capacity Units (m-NCUs) to use for the graph"
  type        = number
}
variable "neptunegraph_graph_public_connectivity" {
  description = "(OPtional Boolean, Default: false) Specifies whether the Graph can be reached over the internet. Access to all graphs requires IAM authentication. When the Graph is publicly reachable, its DNS endpoint resolves to the public IP address from the internet. When the Graph isn't publicly reachable, you need to create a PrivateGraphEndpoint in a given VPC to ensure the DNS name resolves to a private IP address that is reachable from the VPC"
  type        = bool
  default     = false
}
variable "neptunegraph_graph_replica_count" {
  description = "(OPtional Number, Default: 1, Forces new resource) Specifies the number of replicas you want when finished. All replicas will be provisioned in different availability zones. Replica Count should always be less than or equal to 2"
  type        = number
  default     = null
}
variable "neptunegraph_graph_kms_key_identifier" {
  description = "(OPtional String) The ARN for the KMS encryption key. By Default, Neptune Analytics will use an AWS provided key ("AWS_OWNED_KEY"). This parameter is used if you want to encrypt the graph using a KMS Customer Managed Key (CMK)"
  type        = string
  default     = null
}
variable "neptunegraph_graph_tags" {
  description = "(Optional) Key-value tags for the graph"
  type        = map(string)
  default     = {}
}
variable "neptunegraph_graph_vector_search_configuration" {
  description = "(optional) Vector Search Configuration for the Neptune Graph"
  type        = list(object({
    vector_search_dimension = optional(number)
  }))
  default     = []
}
