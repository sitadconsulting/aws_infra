resource "aws_opensearch_authorize_vpc_endpoint_access" "opensearch_authorize_vpc_endpoint_access" {
  account     = var.opensearch_authorize_vpc_endpoint_access_account
  domain_name = var.opensearch_authorize_vpc_endpoint_access_domain_name
}
