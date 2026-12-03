variable "opensearch_package_association_package_id" {
  description = "(Required, Forces new resource) Internal ID of the package to associate with a domain"
  type        = string
}
variable "opensearch_package_association_domain_name" {
  description = "(Required, Forces new resource) Name of the domain to associate the package with"
  type        = string
}
