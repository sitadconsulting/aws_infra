resource "aws_kendra_experience" "kendra_experience" {
  description = var.kendra_experience_description
  index_id    = var.kendra_experience_index_id
  name        = var.kendra_experience_name
  role_arn    = var.kendra_experience_role_arn
  
  dynamic "configuration" {
    for_each = var.kendra_experience_configuration
      content {
        dynamic "content_source_configuration" {
          for_each = configuration.value.content_source_configuration
            content {
              data_source_ids    = content_source_configuration.value["data_source_ids"]
              direct_put_content = content_source_configuration.value["direct_put_content"]
              faq_ids            = content_source_configuration.value["faq_ids"]
            }
        }
        dynamic "user_identity_configuration" {
          for_each = configuration.value.user_identity_configuration
            content {
              identity_attribute_name = user_identity_configuration.value["identity_attribute_name"]
            }
        }
      }
  }
}
