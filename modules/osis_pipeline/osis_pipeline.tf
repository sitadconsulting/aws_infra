resource "aws_osis_pipeline" "osis_pipeline" {
  max_units                   = var.osis_pipeline_max_units
  min_units                   = var.osis_pipeline_min_units
  pipeline_configuration_body = var.osis_pipeline_pipeline_configuration_body 
  pipeline_name               = var.osis_pipeline_pipeline_name
  pipeline_role_arn           = var.osis_pipeline_pipeline_role_arn
  tags                        = var.osis_pipeline_tags
  
  dynamic "buffer_options" {
    for_each = var.osis_pipeline_buffer_options
      content {
        persistent_buffer_enabled = buffer_options.value["persistent_buffer_enabled"]
      }
  }
  dynamic "encryption_at_rest_options" {
    for_each = var.osis_pipeline_encryption_at_rest_options
      content {
        kms_key_arn = encryption_at_rest_options.value["kms_key_arn"]
      }
  }
  dynamic "log_publishing_options" {
    for_each = var.osis_pipeline_log_publishing_options
      content {
        is_logging_enabled = log_publishing_options.value["is_logging_enabled"]
        dynamic "cloudwatch_log_destination" {
          for_each = log_publishing_options.value.cloudwatch_log_destination
            content {
              log_group = cloudwatch_log_destination.value["log_group"]
            }
        }
      }
  }
  dynamic "vpc_options" {
    for_each = var.osis_pipeline_vpc_options
      content {
        subnet_ids              = vpc_options.value["subnet_ids"]
        security_group_ids      = vpc_options.value["security_group_ids"]
        vpc_endpoint_management = vpc_options.value["vpc_endpoint_management"]
      }
  }
}
