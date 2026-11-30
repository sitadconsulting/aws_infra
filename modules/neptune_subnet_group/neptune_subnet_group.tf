resource "aws_neptune_subnet_group" "neptune_subnet_group" {
  description = var.neptune_subnet_group_description
  name        = var.neptune_subnet_group_name
  name_prefix = var.neptune_subnet_group_name_prefix
  subnet_ids  = var.neptune_subnet_group_subnet_ids
  tags        = var.neptune_subnet_group_tags
}
