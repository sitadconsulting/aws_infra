variable "opensearch_authorize_vpc_endpoint_access_account" {
  description = "(Required) AWS account ID to grant access to"
  type        = string
}
variable "opensearch_authorize_vpc_endpoint_access_domain_name" {
  description = "(Required) Name of OpenSearch Service domain to provide access to"
  type        = string
}
