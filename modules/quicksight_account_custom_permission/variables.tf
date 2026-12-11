variable "quicksight_account_custom_permission_custom_permissions_name" {
  description = "(Required) Name of the custom permissions profile to apply to the account"
  type        = string
}
variable "quicksight_account_custom_permission_aws_account_id" {
  description = "(Optional) AWS account ID. Defaults to the account ID determined from the provider configuration"
  type        = string
  default     = null
}
