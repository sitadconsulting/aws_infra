resource "aws_neptune_cluster_parameter_group" "neptune_cluster_parameter_group" {
  description = var.neptune_cluster_parameter_group_description
  family      = var.neptune_cluster_parameter_group_family
  name        = var.neptune_cluster_parameter_group_name
  name_prefix = var.neptune_cluster_parameter_group_name_prefix
  tags        = var.neptune_cluster_parameter_group_tags
 
  dynamic "parameter" {
    for_each = var.neptune_cluster_parameter_group_parameter
      content {
        apply_method = parameter.value["apply_method"]
        name         = parameter.value["name"]
        value        = parameter.value["value"]
      }
  }
}
