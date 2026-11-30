resource "aws_neptunegraph_graph" "neptunegraph_graph" {
  deletion_protection = var.neptunegraph_graph_deletion_protection
  graph_name          = var.neptunegraph_graph_graph_name
  provisioned_memory  = var.neptunegraph_graph_provisioned_memory
  public_connectivity = var.neptunegraph_graph_public_connectivity
  replica_count       = var.neptunegraph_graph_replica_count
  kms_key_identifier  = var.neptunegraph_graph_kms_key_identifier
  tags                = var.neptunegraph_graph_tags

  dynamic "vector_search_configuration" {
    for_each = var.neptunegraph_graph_vector_search_configuration
      content {
        vector_search_dimension = vector_search_configuration.value["vector_search_dimension"]
      }
  }
}
