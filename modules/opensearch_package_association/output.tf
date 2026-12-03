output "opensearch_package_association_id" {
  description = "The ID of the package association"
  value       = element(concat(aws_opensearch_package_association.opensearch_package_association.*.id, [""]), 0)
}
