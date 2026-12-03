resource "aws_opensearch_package_association" "opensearch_package_association" {
  package_id  = var.opensearch_package_association_package_id
  domain_name = var.opensearch_package_association_domain_name
}
