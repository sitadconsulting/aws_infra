resource "aws_organizations_aws_service_access" "organizations_aws_service_access" {
  service_principal = var.organizations_aws_service_access_service_principal
}
