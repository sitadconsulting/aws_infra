output "opensearch_authorize_vpc_endpoint_access_authorized_principal" {
  description = "Information about the Amazon Web Services account or service that was provided access to the domain"
  value       = element(concat(aws_opensearch_authorize_vpc_endpoint_access.opensearch_authorize_vpc_endpoint_access.*.authorized_principal, [""]), 0)
}
