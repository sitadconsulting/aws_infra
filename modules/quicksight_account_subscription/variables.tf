variable "quicksight_account_subscription_account_name" {
  description = "(Required) Name of your Amazon QuickSight account. This name is unique over all of AWS, and it appears only when users sign in"
  type        = string
}
variable "quicksight_account_subscription_active_directory_name" {
  description = "(Optional) Name of your Active Directory. This field is required if ACTIVE_DIRECTORY is the selected authentication method of the new Amazon QuickSight account"
  type        = string
  default     = null
}
variable "quicksight_account_subscription_admin_group" {
  description = "(Optional) Admin group associated with your Active Directory or IAM Identity Center account. Either this field or admin_pro_group is required if ACTIVE_DIRECTORY or IAM_IDENTITY_CENTER is the selected authentication method of the new Amazon QuickSight account"
  type        = string
  default     = null
}
variable "quicksight_account_subscription_admin_pro_group" {
  description = "(Optional) Admin PRO group associated with your Active Directory or IAM Identity Center account. Either this field or admin_group is required if ACTIVE_DIRECTORY or IAM_IDENTITY_CENTER is the selected authentication method of the new Amazon QuickSight account"
  type        = string
  default     = null
}
variable "quicksight_account_subscription_authentication_method" {
  description = "(Required) Method that you want to use to authenticate your Amazon QuickSight account. Currently, the valid values for this parameter are IAM_AND_QUICKSIGHT, IAM_ONLY, IAM_IDENTITY_CENTER, and ACTIVE_DIRECTORY"
  type        = string
}
variable "quicksight_account_subscription_author_group" {
  description = "(Optional) Author group associated with your Active Directory or IAM Identity Center account"
  type        = string
  default     = null
}
variable "quicksight_account_subscription_author_pro_group" {
  description = "(Optional) Author PRO group associated with your Active Directory or IAM Identity Center account"
  type        = string
  default     = null
}
variable "quicksight_account_subscription_aws_account_id" {
  description = "(Optional, Forces new resource) AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider"
  type        = string
  default     = null
}
variable "quicksight_account_subscription_contact_number" {
  description = "(Optional) 10-digit phone number for the author of the Amazon QuickSight account to use for future communications. This field is required if ENTERPRISE_AND_Q is the selected edition of the new Amazon QuickSight account"
  type        = number
  default     = null
}
variable "quicksight_account_subscription_directory_id" {
  description = "(Optional) Active Directory ID that is associated with your Amazon QuickSight account"
  type        = string
  default     = null
}
variable "quicksight_account_subscription_edition" {
  description = "(Required) Edition of Amazon QuickSight that you want your account to have. Currently, you can choose from STANDARD, ENTERPRISE or ENTERPRISE_AND_Q"
  type        = string
}
variable "quicksight_account_subscription_email_address" {
  description = "(Optional) Email address of the author of the Amazon QuickSight account to use for future communications. This field is required if ENTERPRISE_AND_Q is the selected edition of the new Amazon QuickSight account"
  type        = string
  default     = null
}
variable "quicksight_account_subscription_first_name" {
  description = "(Optional) First name of the author of the Amazon QuickSight account to use for future communications. This field is required if ENTERPRISE_AND_Q is the selected edition of the new Amazon QuickSight account"
  type        = string
  default     = null
}
variable "quicksight_account_subscription_iam_identity_center_instance_arn" {
  description = "(Optional) ARN for the IAM Identity Center instance"
  type        = string
  default     = null
} 
variable "quicksight_account_subscription_last_name" {
  description = "(Optional) Last name of the author of the Amazon QuickSight account to use for future communications. This field is required if ENTERPRISE_AND_Q is the selected edition of the new Amazon QuickSight account"
  type        = string
  default     = null
}
variable "quicksight_account_subscription_notification_email" {
  description = "(Required) Email address that you want Amazon QuickSight to send notifications to regarding your Amazon QuickSight account or Amazon QuickSight subscription"
  type        = string
}
variable "quicksight_account_subscription_reader_group" {
  description = "(Optional) Reader group associated with your Active Directory or IAM Identity Center account"
  type        = string
  default     = null
}
variable "quicksight_account_subscription_reader_pro_group" {
  description = "(Optional) Reader PRO group associated with your Active Directory or IAM Identity Center account"
  type        = string
  default     = null
}
variable "quicksight_account_subscription_realm" {
  description = "(Optional) Realm of the Active Directory that is associated with your Amazon QuickSight account. This field is required if ACTIVE_DIRECTORY is the selected authentication method of the new Amazon QuickSight account"
  type        = string
  default     = null
}
