variable "kendra_index_description" {
  description = "(Optional) Description of the Index"
  type        = string
  default     = null
}
variable "kendra_index_edition" {
  description = "(Optional) Amazon Kendra edition to use for the index. Choose DEVELOPER_EDITION for indexes intended for development, testing, or proof of concept. Use ENTERPRISE_EDITION for your production databases. Use GEN_AI_ENTERPRISE_EDITION for creating generative AI applications. Once you set the edition for an index, it can't be changed. Defaults to ENTERPRISE_EDITION"
  type        = string
  default     = null
}
variable "kendra_index_name" {
  description = "(Required) Name of the Index"
  type        = string
}
variable "kendra_index_role_arn" {
  description = "(Required) AWS Identity and Access Management (IAM) role that gives Amazon Kendra permissions to access your Amazon CloudWatch logs and metrics. This is also the role you use when you call the BatchPutDocument API to index documents from an Amazon S3 bucket"
  type        = string
}
variable "kendra_index_tags" {
  description = "(Optional) Map of tags to assign to the Index"
  type        = map(string)
  default     = {}
}
variable "kendra_index_user_context_policy" {
  description = "(Optional) User context policy. Valid values are ATTRIBUTE_FILTER or USER_TOKEN. Defaults to ATTRIBUTE_FILTER"
  type        = string
  default     = null
}
variable "kendra_index_capacity_units" {
  description = "(Optional) Block that sets the number of additional document storage and query capacity units that should be used by the index"
  type        = list(object({
    query_capacity_units   = optional(number)
    storage_capacity_units = optional(number)
  }))
  default     = []
}
variable "kendra_index_document_metadata_configuration_updates" {
  description = "(Optional) One or more blocks that specify the configuration settings for any metadata applied to the documents in the index. Minimum number of 0 items. Maximum number of 500 items. If specified, you must define all elements, including those that are provided by default. These index fields are documented at Amazon Kendra Index documentation. For an example resource that defines these default index fields, refer to the default example above. For an example resource that appends additional index fields, refer to the append example above. All arguments for each block must be specified. Note that blocks cannot be removed since index fields cannot be deleted"
  type        = list(object({
    name      = string
    type      = string 
    relevance = optional(list(object({
      duration              = optional(string)
      freshness             = optional(bool)
      importance            = optional(number)
      rank_order            = optional(string)
      values_importance_map = optional(map(number))
    })), [])
    search    = optional(list(object({
      displayable = optional(bool)
      facetable   = optional(bool)
      searchable  = optional(bool)
      sortable    = optional(bool)
    })), [])
  }))
  default     = []
}
variable "kendra_index_server_side_encryption_configuration" {
  description = "(Optional) Block that specifies the identifier of the AWS KMS customer managed key (CMK) that's used to encrypt data indexed by Amazon Kendra. Amazon Kendra doesn't support asymmetric CMKs"
  type        = list(object({
    kms_key_id = optional(string)  
  }))
  default     = []
}
variable "kendra_index_user_group_resolution_configuration" {
  description = "(Optional) Block that enables fetching access levels of groups and users from an AWS Single Sign-On identity source. To configure this"
  type        = list(object({
    user_group_resolution_mode = string
  }))
  default     = []
}
variable "kendra_index_user_token_configurations" {
  description = "(Optional) Block that specifies the user token configuration"
  type        = list(object({
    json_token_type_configuration = optional(list(object({
      group_attribute_field     = string
      user_name_attribute_field = string
    })), [])
    jwt_token_type_configuration  = optional(list(object({
      claim_regex               = optional(string)
      group_attribute_field     = optional(string)
      issuer                    = optional(string)
      key_location              = string
      secrets_manager_arn       = optional(string)
      url                       = optional(string)
      user_name_attribute_field = optional(string)
    })), [])
  }))
  default     = []
}
