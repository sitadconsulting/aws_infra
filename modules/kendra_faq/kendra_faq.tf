resource "aws_kendra_faq" "kendra_faq" {
  description   = var.kendra_faq_description
  file_format   = var.kendra_faq_file_format
  index_id      = var.kendra_faq_index_id
  language_code = var.kendra_faq_language_code
  name          = var.kendra_faq_name
  rola_arn      = var.kendra_faq_role_arn
  tags          = var.kendra_faq_tags

  dynamic "s3_path" {
    for_each = var.kendra_faq_s3_path
      content {
        bucket = s3_path.value["bucket"]
        key    = s3_path.value["key"]
      }
  }
}
