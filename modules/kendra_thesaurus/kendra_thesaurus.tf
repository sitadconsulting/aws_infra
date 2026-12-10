resource "aws_kendra_thesaurus" "kendra_thesaurus" {
  description = var.kendra_thesaurus_description
  index_id    = var.kendra_thesaurus_index_id
  name        = var.kendra_thesaurus_name
  role_arn    = var.kendra_thesaurus_role_arn
  tags        = var.kendra_thesaurus_tags

  dynamic "source_s3_path" {
    for_each = var.kendra_thesaurus_source_s3_path
      content {
        bucket = source_s3_path.value["bucket"]
        key    = source_s3_path.value["key"]
      }
  }
}
