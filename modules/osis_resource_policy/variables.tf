variable "osis_resource_policy_policy" {
  description = "(Required) JSON-formatted policy to attach to the resource"
  type        = string
}
variable "osis_resource_policy_resource_arn" {
  description = "(Required) ARN of the resource to attach the policy to"
  type        = string
}
