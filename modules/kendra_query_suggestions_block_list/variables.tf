variable "kendra_query_suggestions_block_list_description" {
  description = "(Optional) Description for a block list"
  type        = string 
  default     = null
}
variable "kendra_query_suggestions_block_list_index_id" {
  description = "(Required, Forces New Resource) Identifier of the index for a block list"
  type        = string
}
variable "kendra_query_suggestions_block_list_name" {
  description = "(Required) Name for the block list"
  type        = string
}
variable "kendra_query_suggestions_block_list_role_arn" {
  description = "(Required) IAM (Identity and Access Management) role used to access the block list text file in S3"
  type        = string
}
variable "kendra_query_suggestions_block_list_tags" {
  description = "(Optional) Key-value map of resource tags"
  type        = map(string)
  default     = {}
}
variable "kendra_query_suggestions_block_list_source_s3_path" {
  description = "(Required) S3 path where your block list text file is located"
  type        = list(object({
    bucket = string
    key    = string
  }))
  default     = []
}
