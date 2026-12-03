variable "opensearchserverless_security_config_description" {
  description = "(Optional) Description of the security configuration"
  type        = string
  default     = null
}
variable "opensearchserverless_security_config_name" {
  description = "(Required, Forces new resource) Name of the policy"
  type        = string
}
variable "opensearchserverless_security_config_type" {
  description = "(Required) Type of configuration. Valid values are saml, iamidentitycenter and iamfederation"
  type        = string
}
variable "opensearchserverless_security_config_iam_federation_options" {
  description = "(Optional) Configuration block for IAM Federation options. Required if type is set to iamfederation"
  type        = list(object({
    group_attribute = optional(string)
    user_attribute  = optional(string)
  }))
  default     = []
}
variable "opensearchserverless_security_config_iam_identity_center_options" {
  description = "(Optional) Configuration block for IAM Identity Center options. Required if type is set to iamidentitycenter"
  type        = list(object({
    group_attribute = optional(string)
    instance_arn    = string
    user_attribute  = optional(string)
  }))
  default     = []
}
variable "opensearchserverless_security_config_saml_options" {
  description = "(Optional) Configuration block for SAML options. Required if type is set to saml"
  type        = list(object({
    group_attribute = optional(string)
    metadata        = string
    session_timeout = optional(number)
    user_attribute  = optional(string)
  }))
}
