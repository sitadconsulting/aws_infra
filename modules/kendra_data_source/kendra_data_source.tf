resource "aws_kendra_data_source" "kendra_data_source" {
  description   = var.kendra_data_source_description
  index_id      = var.kendra_data_source_index_id
  language_code = var.kendra_data_source_language_code
  name          = var.kendra_data_source_name
  role_arn      = var.kendra_data_source_role_arn
  schedule      = var.kendra_data_source_schedule
  tags          = var.kendra_data_source_tags
  type          = var.kendra_data_source_type

  dynamic "configuration" {
    for_each = var.kendra_data_source_configuration
      content {
        dynamic "template_configuration" {
          for_each = configuration.value.template_configuration
            content {
              template = template_configuration.value["template"]
            }
        }
      }
  }
  dynamic "custom_document_enrichment_configuration" {
    for_each = var.kendra_data_source_custom_document_enrichment_configuration
      content {
        role_arn = custom_document_enrichment_configuration.value["role_arn"]
        dynamic "inline_configurations" {
          for_each = custom_document_enrichment_configuration.value.inline_configurations
            content {
              document_content_deletion = inline_configurations.value["document_content_deletion"]
              dynamic "condition" {
                for_each = inline_configurations.value.condition
                  content {
                    condition_document_attribute_key = condition.value["condition_document_attribute_key"]
                    operator                         = condition.value["operator"]
                    dynamic "condition_on_value" {
                      for_each = condition.value.condition_on_value
                        content {
                          date_value        = condition_on_value.value["date_value"]
                          long_value        = condition_on_value.value["long_value"]
                          string_list_value = condition_on_value.value["string_list_value"]
                          string_value      = condition_on_value.value["string_value"]
                        }
                    }
                  }
              }
              dynamic "target" {
                for_each = inline_configurations.value.target
                  content {
                    target_document_attribute_key            = target.value["target_document_attribute_key"]
                    target_document_attribute_value_deletion = target.value["target_document_attribute_value_deletion"]
                    dynamic "target_document_attribute_value" {
                      for_each = target.value.target_document_attribute_value
                        content {
                          date_value        = target_document_attribute_value.value["date_value"]
                          long_value        = target_document_attribute_value.value["long_value"]
                          string_list_value = target_document_attribute_value.value["string_list_value"]
                          string_value      = target_document_attribute_value.value["string_value"]
                        }
                    }
                  }
              }
            }
        }
        dynamic "post_extraction_hook_configuration" {
          for_each = custom_document_enrichment_configuration.value.post_extraction_hook_configuration
            content {
              lambda_arn = post_extraction_hook_configuration.value["lambda_arn"]
              s3_bucket  = post_extraction_hook_configuration.value["s3_bucket"]
              dynamic "invocation_condition" {
                for_each = post_extraction_hook_configuration.value.invocation_condition
                  content {
                    condition_document_attribute_key = invocation_condition.value["condition_document_attribute_key"]
                    operator                         = invocation_condition.value["operator"]
                    dynamic "condition_on_value" {
                      for_each = invocation_condition.value.condition_on_value
                        content {
                          date_value        = condition_on_value.value["date_value"]
                          long_value        = condition_on_value.value["long_value"]
                          string_list_value = condition_on_value.value["string_list_value"]
                          string_value      = condition_on_value.value["string_value"]
                        }
                    }
                  }
              }
            }
        }
        dynamic "pre_extraction_hook_configuration" {
          for_each = custom_document_enrichment_configuration.value.pre_extraction_hook_configuration
            content {
              lambda_arn = pre_extraction_hook_configuration.value["lambda_arn"]
              s3_bucket  = pre_extraction_hook_configuration.value["s3_bucket"]
              dynamic "invocation_condition" {
                for_each = pre_extraction_hook_configuration.value.invocation_condition
                  content {
                    condition_document_attribute_key = invocation_condition.value["condition_document_attribute_key"]
                    operator                         = invocation_condition.value["operator"]
                    dynamic "condition_on_value" {
                      for_each = invocation_condition.value.condition_on_value
                        content {
                          date_value        = condition_on_value.value["date_value"]
                          long_value        = condition_on_value.value["long_value"]
                          string_list_value = condition_on_value.value["string_list_value"]
                          string_value      = condition_on_value.value["string_value"]
                        }
                    }
                  }
              }
            }
        }
      }
  }
}
