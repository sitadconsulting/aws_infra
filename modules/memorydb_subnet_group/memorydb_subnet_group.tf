resource "aws_memorydb_subnet_group" "memorydb_subnet_group" {
  description = var.memorydb_subnet_group_description
  name        = var.memorydb_subnet_group_name
  name_prefix = var.memorydb_subnet_group_name_prefix
  subnet_ids  = var.memorydb_subnet_group_subnet_ids
  tags        = var.memorydb_subnet_group_tags
}
