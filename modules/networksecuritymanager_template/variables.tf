variable "networksecuritymanager_template_description" {
  description = "(Optional) Description of the template"
  type        = string
  default     = null
}
variable "networksecuritymanager_template_firewall_type" {
  description = "(Required, Forces new resource) Firewall type of the template. Valid values: WAF, IGW_FIREWALL"
  type        = string
}
variable "networksecuritymanager_template_is_published" {
  description = "(Optional) Whether to publish the template. When true, the template is saved in the published (ACTIVE) state. When false, it is saved as a draft (DRAFT); for a published template, the draft is saved on top of the published version. Defaults to true"
  type        = bool
  default     = true
}
variable "networksecuritymanager_template_name" {
  description = "(Required, Forces new resource) Name of the template"
  type        = string
}
variable "networksecuritymanager_template_rule_arns" {
  description = "(Required) Ordered list of ARNs of the rules to associate with the template. Specify 1 to 50 rules. Each rule can be associated only once"
  type        = list(string)
}
variable "networksecuritymanager_template_tags" {
  description = "(Optional) Map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
