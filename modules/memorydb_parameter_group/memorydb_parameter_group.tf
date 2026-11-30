resource "aws_memorydb_parameter_group" "memorydb_parameter_group" {
  description = var.memorydb_parameter_group_description
  family      = var.memorydb_parameter_group_family
  name        = var.memorydb_parameter_group_name
  name_prefix = var.memorydb_parameter_group_name_prefix
  tags        = var.memorydb_parameter_group_tags


  dynamic "parameter" {
    for_each = var.memorydb_parameter_group_parameter
      content {
        name  = parameter.value["name"]
        value = parameter.value["value"]
      }
  }
}
