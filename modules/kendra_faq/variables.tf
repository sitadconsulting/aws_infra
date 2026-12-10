variable "kendra_faq_description" {
  description = "(Optional, Forces new resource) Description for a FAQ"
  type        = string
  default     = null
}
variable "kendra_faq_file_format" {
  description = "(Optional, Forces new resource) File format used by the input files for the FAQ. Valid Values are CSV, CSV_WITH_HEADER, JSON"
  type        = string
  default     = null
}
variable "kendra_faq_index_id" {
  description = "(Required, Forces new resource) Identifier of the index for a FAQ"
  type        = string
}
variable "kendra_faq_language_code" {
  description = "(Optional, Forces new resource) Code for a language. This shows a supported language for the FAQ document. English is supported by default"
  type        = string
  default     = null
}
variable "kendra_faq_name" {
  description = "(Required, Forces new resource) Name that should be associated with the FAQ"
  type        = string
}
variable "kendra_faq_role_arn" {
  description = "(Required, Forces new resource) ARN of a role with permission to access the S3 bucket that contains the FAQs"
  type        = string
}
variable "kendra_faq_tags" {
  description = "(Optional) Key-value map of resource tags"
  type        = map(string)
  default     = {}
}
variable "kendra_faq_s3_path" {
  description = "(Required, Forces new resource) S3 location of the FAQ input data"
  type        = list(object({
    bucket = string
    key    = string
  }))
}
