resource "aws_organizations_organization" "organizations_organization" {
  aws_service_access_principals = var.organizations_organization_aws_service_access_principals
  enabled_policy_types          = var.organizations_organization_enabled_policy_types
  feature_set                   = var.organizations_organization_feature_set
  return_organization_only      = var.organizations_organization_return_organization_only
}
