variable "kendra_thesaurus_description" {
  description = "(Optional) Description for a thesaurus"
  type        = string
  default     = null
}
variable "kendra_thesaurus_index_id" {
  description = "(Required, Forces new resource) Identifier of the index for a thesaurus"
  type        = string
}
variable "kendra_thesaurus_name" {
  description = "(Required) Name for the thesaurus"
  type        = string
}
variable "kendra_thesaurus_role_arn" {
  description = "(Required) IAM (Identity and Access Management) role used to access the thesaurus file in S3"
  type        = string
}
variable "kendra_thesaurus_tags" {
  description = "(Optional) Key-value map of resource tags"
  type        = map(string)
  default     = {}
}
variable "kendra_thesaurus_source_s3_path" {
  description = "(Required) S3 path where your thesaurus file sits in S3"
  type        = list(object({
    bucket = string
    key    = string
  }))
}
