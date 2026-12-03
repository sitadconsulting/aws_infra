variable "opensearchserverless_lifecycle_policy_description" {
  description = "(Optional) Description of the policy"
  type        = string
  default     = null
}
variable "opensearchserverless_lifecycle_policy_name" {
  description = "(Required) Name of the policy"
  type        = string
}
variable "opensearchserverless_lifecycle_policy_policy" {
  description = "(Required) JSON policy document to use as the content for the new policy"
  type        = string
}
variable "opensearchserverless_lifecycle_policy_type" {
  description = "(Required) Type of lifecycle policy. Must be retention"
  type        = string
}
