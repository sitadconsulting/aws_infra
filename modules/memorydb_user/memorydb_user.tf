resource "aws_memorydb_user" "memorydb_user" {
  access_string = var.memorydb_user_access_string
  user_name     = var.memorydb_user_user_name
  tags          = var.memorydb_user_tags

  dynamic "authentication_mode" {
    for_each = var.memorydb_user_authentication_mode
      content {
        passwords = authentication_mode.value["passwords"]
        type      = authentication_mode.value["type"]
      }
  }
}
