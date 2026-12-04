resource "aws_organizations_delegated_administrator" "organizations_delegated_administrator" {
  account_id        = var.organizations_delegated_administrator_account_id
  service_principal = var.organizations_delegated_administrator_service_principal
}
