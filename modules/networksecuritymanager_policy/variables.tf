variable "networksecuritymanager_policy_description" {
  description = "(Optional) Description of the policy"
  type        = string
  default     = null
}
variable "networksecuritymanager_policy_firewall_type" {
  description = "(Required) Firewall type of the policy. Valid values: WAF, SHIELD_ADVANCED, IGW_FIREWALL. Changing this value forces a new resource"
  type        = string
}
variable "networksecuritymanager_policy_is_published" {
  description = "(Optional) Whether to publish the policy. When true, the policy is saved in the published (ACTIVE) state. When false, it is saved as a draft (DRAFT); for a published policy, the draft is saved on top of the published version. Defaults to true"
  type        = bool
  default     = true
}
variable "networksecuritymanager_policy_name" {
  description = "(Required) Name of the policy. Changing this value forces a new resource"
  type        = string
}
variable "networksecuritymanager_policy_priority" {
  description = "(Required) Priority of the policy. A lower number indicates a higher priority. Minimum value of 1. Must be unique across policies in the AWS account"
  type        = number
}
variable "networksecuritymanager_policy_tags" {
  description = "(Optional) Map of tags assigned to the resource"
  type        = map(string)
  default     = {}
}
variable "networksecuritymanager_policy_configuration" {
  description = "(Required) Settings that control the policy's behavior"
  type        = list(object({
    remediation_enabled = bool
    resources_clean_up  = bool
    igw_firewall_config = optional(list(object({
      default_subnet_connectivity  = string
      subnet_connectivity_override = optional(list(object({
        connectivity_type = string
        scope_arn         = list(string)
      })), [])
    })), [])
    waf_config          = optional(list(object({
      conflict_resolution                  = string
      existing_customer_web_acl_resolution = string 
    })), []) 
  }))
}
variable "networksecuritymanager_policy_template_or_rule" {
  description = "(Optional) Ordered list of templates and rules to associate with the policy. For WAF policies, specify 1 to 100 entries, of which at most 2 can be templates. IGW_FIREWALL policies require at least 1 entry. Must be omitted for SHIELD_ADVANCED policies"
  type        = list(object({
    rule_identifier     = optional(string)
    template_identifier = optional(string)
  }))
  default     = []
}
