variable "opensearch_domain_policy_access_policies" {
  description = "(Optional) IAM policy document specifying the access policies for the domain"
  type        = string
  default     = null
}
variable "opensearch_domain_policy_domain_name" {
  description = "(Required) Name of the domain"
  type        = string
}
