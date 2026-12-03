resource "aws_opensearchserverless_collection_group" "opensearchserverless_collection_group" {
  description      = var.opensearchserverless_collection_group_description
  generation       = var.opensearchserverless_collection_group_generation
  name             = var.opensearchserverless_collection_group_name
  standby_replicas = var.opensearchserverless_collection_group_standby_replicas
  tags             = var.opensearchserverless_collection_group_tags

  dynamic "capacity_limits" {
    for_each = var.opensearchserverless_collection_group_capacity_limits
      content {
        max_indexing_capacity_in_ocu = capacity_limits.value["max_indexing_capacity_in_ocu"]
        max_search_capacity_in_ocu   = capacity_limits.value["max_search_capacity_in_ocu"]
        min_indexing_capacity_in_ocu = capacity_limits.value["min_indexing_capacity_in_ocu"]
        min_search_capacity_in_ocu   = capacity_limits.value["min_search_capacity_in_ocu"]
      }
  }
}
