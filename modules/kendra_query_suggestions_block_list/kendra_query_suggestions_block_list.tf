resource "aws_kendra_query_suggestions_block_list" "kendra_query_suggestions_block_list" {
  description = var.kendra_query_suggestions_block_list_description
  index_id    = var.kendra_query_suggestions_block_list_index_id
  name        = var.kendra_query_suggestions_block_list_name
  role_arn    = var.kendra_query_suggestions_block_list_role_arn
  tags        = var.kendra_query_suggestions_block_list_tags

  dynamic "source_s3_path" {
    for_each = var.kendra_query_suggestions_block_list_source_s3_path
      content {
        bucket = source_s3_path.value["bucket"]
        key    = source_s3_path.value["key"]
      }
  }
}
