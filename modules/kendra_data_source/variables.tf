variable "kendra_data_source_description" {
  description = "(Optional) Description for the Data Source connector"
  type        = string
  default     = null
}
variable "kendra_data_source_index_id" {
  description = "(Required, Forces new resource) Identifier of the index for your Amazon Kendra data source"
  type        = string
}
variable "kendra_data_source_language_code" {
  description = "(Optional) Code for a language. This allows you to support a language for all documents when creating the Data Source connector. English is supported by default. For more information on supported languages, including their codes"
  type        = string
  default     = null
}
variable "kendra_data_source_name" {
  description = "(Required) Name for your data source connector"
  type        = string
}
variable "kendra_data_source_role_arn" {
  description = "(Optional) ARN of a role with permission to access the data source connector. You can't specify the role_arn parameter when the type parameter is set to CUSTOM. The role_arn parameter is required for all other data sources"
  type        = string
  default     = null
}
variable "kendra_data_source_schedule" {
  description = "(Optional) Sets the frequency for Amazon Kendra to check the documents in your Data Source repository and update the index. If you don't set a schedule Amazon Kendra will not periodically update the index. You can call the StartDataSourceSyncJob API to update the index"
  type        = string
  default     = null
}
variable "kendra_data_source_tags" {
  description = "(Optional) Key-value map of resource tags"
  type        = map(string)
  default     = {}
}
variable "kendra_data_source_type" {
  description = "(Required, Forces new resource) Type of data source repository"
  type        = string
}
variable "kendra_data_source_configuration" {
  description = "(Optional) Configuration information to connect to your Data Source repository. You can't specify the configuration block when the type parameter is set to CUSTOM"
  type        = list(object({
    template_configuration = optional(list(object({
      template = string
    })), [])
  }))
  default     = []
}
variable "kendra_data_source_custom_document_enrichment_configuration" {
  description = "(Optional) Configuration information for altering document metadata and content during the document ingestion process"
  type        = list(object({
    role_arn                           = 
    inline_configurations              = optional(list(object({
      document_content_deletion = optional(bool)
      condition                 = optional(list(object({
        condition_document_attribute_key = string
        operator                         = string
        condition_on_value               = optional(list(object({
          date_value        = optional(string)
          long_value        = optional(number)
          string_list_value = optional(list(string))
          string_value      = optional(string)
        })), [])
      })), [])
      target                    = optional(list(object({
        target_document_attribute_key            = optional(string)
        target_document_attribute_value_deletion = optional(bool)
        target_document_attribute_value          = optional(list(object({
          date_value        = optional(string)
          long_value        = optional(number)
          string_list_value = optional(list(string))
          string_value      = optional(string)
        })), [])
      })), [])
    })), [])
    post_extraction_hook_configuration = optional(list(object({
      lambda_arn           = string
      s3_bucket            = string
      invocation_condition = optional(list(object({
        condition_document_attribute_key = string
        operator                         = string
        condition_on_value               = optional(list(object({
          date_value        = optional(string)
          long_value        = optional(number)
          string_list_value = optional(list(string))
          string_value      = optional(string)
        })), [])
      })), [])
    })), [])
    pre_extraction_hook_configuration  = optional(list(object({
      lambda_arn           = string
      s3_bucket            = string
      invocation_condition = optional(list(object({
        condition_document_attribute_key = string
        operator                         = string
        condition_on_value               = optional(list(object({
          date_value        = optional(string)
          long_value        = optional(number)
          string_list_value = optional(list(string))
          string_value      = optional(string)
        })), [])
      })), [])
    })), [])
  }))
  default     = []
}
