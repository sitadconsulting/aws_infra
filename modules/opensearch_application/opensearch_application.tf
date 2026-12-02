resource "aws_opensearch_application" "opensearch_application" {
  kms_key_arn = var.opensearch_application_kms_key_arn
  name        = var.opensearch_application_name
  tags        = var.opensearch_application_tags

  dynamic "app_config" {
    for_each = var.opensearch_application_app_config
      content {
        key   = app_config.value["key"]
        value = app_config.value["value"]
      }
  }
  dynamic "data_source" {
    for_each = var.opensearch_application_data_source
      content {
        data_source_arn         = data_source.value["data_source_arn"]
        data_source_description = data_source.value["data_source_description"]
      }
  }
  dynamic "iam_identity_center_options" {
    for_each = var.opensearch_application_iam_identity_center_options
      content {
        enabled                                      = iam_identity_center_options.value["enabled"]
        iam_identity_center_instance_arn             = iam_identity_center_options.value["iam_identity_center_instance_arn"]
        iam_role_for_identity_center_application_arn = iam_identity_center_options.value["iam_role_for_identity_center_application_arn"] 
      }
  }
}
