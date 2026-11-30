resource "aws_memorydb_acl" "memorydb_acl" {
  name        = var.memorydb_acl_name
  name_prefix = var.memorydb_acl_name_prefix
  tags        = var.memorydb_acl_tags
  user_names  = var.memorydb_acl_user_names
}
