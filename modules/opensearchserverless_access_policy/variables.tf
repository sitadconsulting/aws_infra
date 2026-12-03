variable "opensearchserverless_access_policy_description" {
  description = "(Optional) Description of the policy. Typically used to store information about the permissions defined in the policy"
  type        = string
  default     = null
}
variable "opensearchserverless_access_policy_name" {
  description = "(Required) Name of the policy"
  type        = string
}
variable "opensearchserverless_access_policy_policy" {
  description = "(Required) JSON policy document to use as the content for the new policy"
  type        = string
}
variable "opensearchserverless_access_policy_type" {
  description = "(Required) Type of access policy. Must be data"
  type        = string
}
