variable "organizations_policy_content" {
  description = "(Required) Policy content to add to the new policy. For example, if you create a service control policy (SCP), this string must be JSON text that specifies the permissions that admins in attached accounts can delegate to their users, groups, and roles. For more information about the AI Services opt-out Policy syntax, see the AI Services opt-out Policy Syntax documentation. For more information about the Backup Policy syntax, see the Backup Policy Syntax documentation. For more information about the Bedrock Policy syntax, see the Bedrock Policy Syntax documentation. For more information about the Chatbot Policy syntax, see the Chatbot Policy Syntax documentation. For more information about the Declarative Policy syntax, see the Declarative Policy Syntax documentation. For more information about the Inspector Policy syntax, see the Inspector Policy Syntax documentation. For more information about the RCP syntax, see the Resource Control Policy Syntax documentation. For more information about the S3 Policy syntax, see the S3 Policy Syntax documentation. For more information about the Security Hub Policy syntax, see the Security Hub Policy Syntax documentation. For more information about the SCP syntax, see the Service Control Policy Syntax documentation. For more information on the Tag Policy syntax, see the Tag Policy Syntax documentation. For more information about the Upgrade Rollout Policy syntax, see the Upgrade Rollout Policy Syntax documentation"
  type        = string
}
variable "organizations_policy_description" {
  description = "(Optional) Description to assign to the policy"
  type        = string
  default     = null
}
variable "organizations_policy_name" {
  description = "(Required) Friendly name to assign to the policy"
  type        = string
}
variable "organizations_policy_skip_destroy" {
  description = "(Optional) If set to true, destroy will not delete the policy and instead just remove the resource from state. This can be useful in situations where the policies (and the associated attachment) must be preserved to meet the AWS minimum requirement of 1 attached policy"
  type        = bool
  default     = null
}
variable "organizations_policy_tags" {
  description = "(Optional) Key-value map of resource tags"
  type        = map(string)
  default     = {}
}
variable "organizations_policy_type" {
  description = "(Optional) Type of policy to create. Valid values are AISERVICES_OPT_OUT_POLICY, BACKUP_POLICY, BEDROCK_POLICY, CHATBOT_POLICY, DECLARATIVE_POLICY_EC2, GUARDDUTY_POLICY, INSPECTOR_POLICY, NETWORK_SECURITY_DIRECTOR_POLICY, RESOURCE_CONTROL_POLICY (RCP), S3_POLICY, SECURITYHUB_POLICY, SERVICE_CONTROL_POLICY (SCP), TAG_POLICY, and UPGRADE_ROLLOUT_POLICY. Defaults to SERVICE_CONTROL_POLICY"
  type        = string
  default     = null
}
