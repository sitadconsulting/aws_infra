resource "aws_memorydb_multi_region_cluster" "memorydb_multi_region_cluster" {
  description                       = var.memorydb_multi_region_cluster_description
  engine                            = var.memorydb_multi_region_cluster_engine
  engine_version                    = var.memorydb_multi_region_cluster_engine_version
  multi_region_cluster_name_suffix  = var.memorydb_multi_region_cluster_multi_region_cluster_name_suffix
  multi_region_parameter_group_name = var.memorydb_multi_region_cluster_multi_region_parameter_group_name 
  node_type                         = var.memorydb_multi_region_cluster_node_type
  num_shards                        = var.memorydb_multi_region_cluster_num_shards
  tags                              = var.memorydb_multi_region_cluster_tags
  tls_enabled                       = var.memorydb_multi_region_cluster_tls_enabled
  update_strategy                   = var.memorydb_multi_region_cluster_update_strategy
}
