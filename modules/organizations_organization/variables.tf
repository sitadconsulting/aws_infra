variable "organizations_organization_aws_service_access_principals" {
  description = "(Optional) List of AWS service principal names for which you want to enable integration with your organization. This is typically in the form of a URL, such as service-abbreviation.amazonaws.com. Organization must have feature_set set to ALL. Some services do not support enablement via this endpoint"
  type        = list(string)
  default     = null
}
variable "organizations_organization_enabled_policy_types" {
  description = "(Optional) List of Organizations policy types to enable in the Organization Root. Organization must have feature_set set to ALL. For additional information about valid policy types (e.g., AISERVICES_OPT_OUT_POLICY, BACKUP_POLICY, BEDROCK_POLICY, CHATBOT_POLICY, DECLARATIVE_POLICY_EC2, GUARDDUTY_POLICY, INSPECTOR_POLICY, RESOURCE_CONTROL_POLICY, S3_POLICY, SECURITYHUB_POLICY, SERVICE_CONTROL_POLICY, TAG_POLICY and UPGRADE_ROLLOUT_POLICY), see the AWS Organizations API Reference. To enable GUARDDUTY_POLICY, aws_service_access_principals must include guardduty.amazonaws.com. To enable INSPECTOR_POLICY, aws_service_access_principals must include inspector2.amazonaws.com. To enable SECURITYHUB_POLICY, aws_service_access_principals must include securityhub.amazonaws.com"
  type        = list(string)
  default     = null
}
variable "organizations_organization_feature_set" {
  description = "(Optional) Specify ALL (default) or CONSOLIDATED_BILLING"
  type        = string
  default     = null
}
variable "organizations_organization_return_organization_only" {
  description = "(Optional) Return (as attributes) only the results of the DescribeOrganization API to avoid API limits. When configured to true only the arn, feature_set, master_account_arn, master_account_email and master_account_id attributes will be returned. All others will be empty. Default: false"
  type        = bool
  default     = null
}
