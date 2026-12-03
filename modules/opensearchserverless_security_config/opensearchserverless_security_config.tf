resource "aws_opensearchserverless_security_config" "opensearchserverless_security_config" {
  description = var.opensearchserverless_security_config_description
  name        = var.opensearchserverless_security_config_name
  type        = var.opensearchserverless_security_config_type

  dynamic "iam_federation_options" {
    for_each = var.opensearchserverless_security_config_iam_federation_options
      content {
        group_attribute = iam_federation_options.value["group_attribute"]
        user_attribute  = iam_federation_options.value["user_attribute"]
      }
  }
  dynamic "iam_identity_center_options" {
    for_each = var.opensearchserverless_security_config_iam_identity_center_options
      content {
        group_attribute = iam_identity_center_options.value["group_attribute"]
        instance_arn    = iam_identity_center_options.value["instance_arn"]
        user_attribute  = iam_identity_center_options.value["user_attribute"]
      }
  }
  dynamic "saml_options" {
    for_each = var.opensearchserverless_security_config_saml_options
      content {
        group_attribute = saml_options.value["group_attribute"]
        metadata        = saml_options.value["metadata"]
        session_timeout = saml_options.value["session_timeout"]
        user_attribute  = saml_options.value["user_attribute"]
      }
  }
}
