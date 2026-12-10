variable "kendra_experience_description" {
  description = "(Optional, Forces new resource if removed) Description for your Amazon Kendra experience"
  type        = string
  default     = null
}
variable "kendra_experience_index_id" {
  description = "(Required, Forces new resource) Identifier of the index for your Amazon Kendra experience"
  type        = string
}
variable "kendra_experience_name" {
  description = "(Required) Name for your Amazon Kendra experience"
  type        = string
}
variable "kendra_experience_role_arn" {
  description = "(Required) ARN of a role with permission to access Query API, QuerySuggestions API, SubmitFeedback API, and AWS SSO that stores your user and group information"
  type        = string
}
variable "kendra_experience_configuration" {
  description = "(Optional) Configuration information for your Amazon Kendra experience. Terraform will only perform drift detection of its value when present in a configuration"
  type        = list(object({
    content_source_configuration = optional(list(object({
      data_source_ids    = optional(list(string))
      direct_put_content = optional(bool)
      faq_ids            = optional(list(string))
    })), [])
    user_identity_configuration  = optional(list(object({
      identity_attribute_name = string
    })), [])
  }))
  default     = []
}
