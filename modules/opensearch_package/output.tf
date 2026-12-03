output "opensearch_package_id" {
  description = "The ID of the package"
  value       = element(concat(aws_opensearch_package.opensearch_package.*.id, [""]), 0)
}
output "opensearch_package_available_package_version" {
  description = "The current version of the package"
  value       = element(concat(aws_opensearch_package.opensearch_package.*.available_package_version, [""]), 0)
}
