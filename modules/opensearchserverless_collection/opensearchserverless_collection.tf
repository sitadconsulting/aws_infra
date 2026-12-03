resource "aws_opensearchserverless_collection" "opensearchserverless_collection" {
  collection_group_name = var.opensearchserverless_collection_collection_group_name
  description           = var.opensearchserverless_collection_description
  name                  = var.opensearchserverless_collection_name
  standby_replicas      = var.opensearchserverless_collection_standby_replicas
  tags                  = var.opensearchserverless_collection_tags
  type                  = var.opensearchserverless_collection_type

  dynamic "encryption_config" {
    for_each = var.opensearchserverless_collection_encryption_config
      content {
        aws_owned_key = encryption_config.value["aws_owned_key"]
        kms_key_arn   = encryption_config.value["kms_key_arn"]
      }
  }
  dynamic "vector_options" {
    for_each = var.opensearchserverless_collection_vector_options
      content {
        serverless_vector_acceleration = vector_options.value["serverless_vector_acceleration"]
      }
  }
}
