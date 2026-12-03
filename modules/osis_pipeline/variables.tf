variable "osis_pipeline_max_units" {
  description = "(Required) The maximum pipeline capacity, in Ingestion Compute Units (ICUs)"
  type        = number
}
variable "osis_pipeline_min_units" {
  description = "(Required) The minimum pipeline capacity, in Ingestion Compute Units (ICUs)"
  type        = number
}
variable "osis_pipeline_pipeline_configuration_body" {
  description = "(Required) The pipeline configuration in YAML format. This argument accepts the pipeline configuration as a string or within a .yaml file. If you provide the configuration as a string, each new line must be escaped with new line character"
  type        = string
}
variable "osis_pipeline_pipeline_name" {
  description = "(Required) Name of the pipeline. Pipeline names are unique across the pipelines owned by an account within an AWS Region"
  type        = string
}
variable "osis_pipeline_pipeline_role_arn" {
  description = "(Optional) ARN of the IAM role that grants the pipeline permission to access AWS resources"
  type        = string
  default     = null
}
variable "osis_pipeline_tags" {
  description = "(Optional) A map of tags to assign to the pipeline"
  type        = map(string)
  default     = {}
}
variable "osis_pipeline_buffer_options" {
  description = "(Optional) Configuration block, to configure persistent buffering for the pipeline"
  type        = list(object({
    persistent_buffer_enabled = bool
  }))
  default     = []
}
variable "osis_pipeline_encryption_at_rest_options" {
  description = "(Optional) Configuration block, to configure encryption for data that is written to a persistent buffer"
  type        = list(object({
    kms_key_arn = string
  }))
  default     = []
}
variable "osis_pipeline_log_publishing_options" {
  description = "(Optional) Configuration block, to configure log publishing"
  type        = list(object({
    is_logging_enabled         = optional(bool)
    cloudwatch_log_destination = optional(list(object({
      log_group = string
    })), [])
  }))
  default     = []
}
variable "osis_pipeline_vpc_options" {
  description = "(Optional) Container for the values required to configure VPC access for the pipeline. If you don't specify these values, OpenSearch Ingestion creates the pipeline with a public endpoint"
  type        = list(object({
    subnet_ids              = list(string)
    security_group_ids      = optional(list(string))
    vpc_endpoint_management = optional(string)
  }))
  default     = []
}
