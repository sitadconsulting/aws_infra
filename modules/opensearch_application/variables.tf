variable "opensearch_application_kms_key_arn" {
  description = "(Optional) ARN of the KMS key used to encrypt the application's data at rest"
  type        = string
  default     = null
}
variable "opensearch_application_name" {
  description = "(Required) The unique name of the OpenSearch application. Names must be unique within an AWS Region for each account. Must be between 3 and 30 characters, start with a lowercase letter, and contain only lowercase letters, numbers, and hyphens"
  type        = string
}
variable "opensearch_application_tags" {
  description = "(Optional) A map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
variable "opensearch_application_app_config" {
  description = "(Optional) Configuration block(s) for OpenSearch application settings"
  type        = list(object({
    key   = optional(string)
    value = optional(string)
  }))
  default     = []
}
variable "opensearch_application_data_source" {
  description = "(Optional) Configuration block(s) for data sources to link to the OpenSearch application"
  type        = list(object({
    data_source_arn         = optional(string)
    data_source_description = optional(string)
  }))
  default     = []
}
variable "opensearch_application_iam_identity_center_options" {
  description = "(Optional) Configuration block for integrating AWS IAM Identity Center with the OpenSearch application"
  type        = list(object({
    enabled                                      = optional(bool)
    iam_identity_center_instance_arn             = optional(string)
    iam_role_for_identity_center_application_arn = optional(string)
  }))
  default     = []
}
