variable "quicksight_account_settings_aws_account_id" {
  description = "(Optional, Forces new resource) AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider"
  type        = string
  default     = null
}
variable "quicksight_account_settings_default_namespace" {
  description = "Optional) Default namespace for this Amazon Web Services account. Currently, the default is default"
  type        = string
  default     = null
}
variable "quicksight_account_settings_termination_protection_enabled" {
  description = "(Optional) Whether to prevent the Amazon QuickSight account from being deleted. If true, it does not allow the account to be deleted and results in an error message if a user tries to make a DeleteAccountSubscription request. If false, it will allow the account to be deleted"
  type        = bool
  default     = null
}
