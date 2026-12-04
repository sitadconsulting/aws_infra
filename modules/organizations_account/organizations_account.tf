resource "aws_organizations_account" "organizations_account" {
  close_on_deletion          = var.organizations_account_close_on_deletion
  create_govcloud            = var.organizations_account_create_govcloud
  email                      = var.organizations_account_email
  iam_user_access_to_billing = var.organizations_account_iam_user_access_to_billing 
  name                       = var.organizations_account_name
  parent_id                  = var.organizations_account_parent_id
  role_name                  = var.organizations_account_role_name
  tags                       = var.organizations_account_tags
}
