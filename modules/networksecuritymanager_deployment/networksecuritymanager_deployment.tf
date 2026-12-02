resource "aws_networksecuritymanager_deployment" "networksecuritymanager_deployment" {
  description  = var.networksecuritymanager_deployment_description
  is_published = var.networksecuritymanager_deployment_is_published
  name         = var.networksecuritymanager_deployment_name
  policy_arns  = var.networksecuritymanager_deployment_policy_arns
  scope_arn    = var.networksecuritymanager_deployment_scope_arn
  tags         = var.networksecuritymanager_deployment_tags

  dynamic "configuration" {
    for_each = var.networksecuritymanager_deployment_configuration
      content {
        enable_cross_account_visibility = configuration.value["enable_cross_account_visibility"]
      }
  }
}
