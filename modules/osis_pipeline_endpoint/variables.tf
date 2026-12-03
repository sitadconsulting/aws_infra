variable "osis_pipeline_endpoint_pipeline_arn" {
  description = "(Required) ARN of the pipeline to create the endpoint for"
  type        = string
}
variable "osis_pipeline_endpoint_vpc_options" {
  description = "(Required) VPC options for the pipeline endpoint"
  type        = list(object({
    security_group_ids = optional(list(string))
    subnet_ids         = list(string)
  }))
}
