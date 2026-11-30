resource "aws_neptune_cluster_endpoint" "neptune_cluster_endpoint" {
  cluster_identifier          = var.neptune_cluster_endpoint_cluster_identifier
  cluster_endpoint_identifier = var.neptune_cluster_endpoint_cluster_endpoint_identifier
  endpoint_type               = var.neptune_cluster_endpoint_endpoint_type
  excluded_members            = var.neptune_cluster_endpoint_excluded_members
  static_members              = var.neptune_cluster_endpoint_static_members
  tags                        = var.neptune_cluster_endpoint_tags
}
