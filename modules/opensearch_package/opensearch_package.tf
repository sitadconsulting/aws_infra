resource "aws_opensearch_package" "opensearch_package" {
  engine_version      = var.opensearch_package_engine_version
  package_description = var.opensearch_package_package_description
  package_name        = var.opensearch_package_package_name
  package_type        = var.opensearch_package_package_type

  dynamic "package_source" {
    for_each = var.opensearch_package_package_source
      content {
        s3_bucket_name = package_source.value["s3_bucket_name"]
        s3_key         = package_source.value["s3_key"]
      }
  }
}
