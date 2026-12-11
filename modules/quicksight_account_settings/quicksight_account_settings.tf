resource "aws_quicksight_account_settings" "quicksight_account_settings" {
  aws_account_id                 = var.quicksight_account_settings_aws_account_id
  default_namespace              = var.quicksight_account_settings_default_namespace
  termination_protection_enabled = var.quicksight_account_settings_termination_protection_enabled
}
