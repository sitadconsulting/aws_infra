resource "aws_quicksight_account_custom_permission" "quicksight_account_custom_permission" {
  custom_permissions_name = var.quicksight_account_custom_permission_custom_permissions_name
  aws_account_id          = var.quicksight_account_custom_permission_aws_account_id
}
