variable "opensearchserverless_security_policy_description" {
  description = "(Optional) Description of the policy. Typically used to store information about the permissions defined in the policy"
  type        = string
  default     = null
}
variable "opensearchserverless_security_policy_name" {
  description = "(Required) Name of the policy"
  type        = string
}
variable "opensearchserverless_security_policy_policy" {
  description = "(Required) JSON policy document to use as the content for the new policy"
  type        = string
}
variable "opensearchserverless_security_policy_type" {
  description = "(Required) Type of security policy. One of encryption or network"
  type        = string
}
