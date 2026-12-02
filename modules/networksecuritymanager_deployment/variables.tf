variable "networksecuritymanager_deployment_description" {
  description = "(Optional) Description of the deployment"
  type        = string
  default     = null
}
variable "networksecuritymanager_deployment_is_published" {
  description = "(Optional) Whether to publish the deployment. When true, the deployment is saved in the published (ACTIVE) state. When false, it is saved as a draft (DRAFT); for a published deployment, the draft is saved on top of the published version. Defaults to true"
  type        = bool
  default     = true
}
variable "networksecuritymanager_deployment_name" {
  description = "(Required, Forces new resource) Name of the deployment"
  type        = string
}
variable "networksecuritymanager_deployment_policy_arns" {
  description = "(Required) Set of ARNs of the policies to deploy. Specify 1 or 2 policies"
  type        = list(string)
}
variable "networksecuritymanager_deployment_scope_arn" {
  description = "(Required) ARN of the scope that selects the accounts and resources the policies apply to"
  type        = string
}
variable "networksecuritymanager_deployment_tags" {
  description = "(Optional) Map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
variable "networksecuritymanager_deployment_configuration" {
  description = "(Required) Settings for the deployment"
  type        = list(object({
    enable_cross_account_visibility = bool
  }))
}
