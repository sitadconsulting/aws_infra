variable "networksecuritymanager_rule_configuration" {
  description = "(Required) Firewall configuration of the rule, as a JSON document. The structure depends on firewall_type and type. For an AWS WAF CONFIGURATION rule, provide a single web ACL setting, such as DefaultAction or VisibilityConfig. For an AWS WAF INSPECTION rule, provide an AWS WAF rule group. For an IGW_FIREWALL INSPECTION rule, provide exactly one of the top-level keys FirewallDefaultAction, FirewallRuleGroupEntry, IpsRuleGroupEntry, PolicyMode or StatefulEngineOptions, for example {\"FirewallDefaultAction\": \"DROP\"}. For an IGW_FIREWALL CONFIGURATION rule, provide LoggingConfiguration"
  type        = string
}
variable "networksecuritymanager_rule_description" {
  description = "(Optional) Description of the rule"
  type        = string
  default     = null
}
variable "networksecuritymanager_rule_firewall_type" {
  description = "(Required, Forces new resource) Firewall type of the rule. Valid values: WAF, IGW_FIREWALL"
  type        = string
}
variable "networksecuritymanager_rule_is_published" {
  description = "(Optional) Whether to publish the rule. When true, the rule is saved in the published (ACTIVE) state. When false, it is saved as a draft (DRAFT); for a published rule, the draft is saved on top of the published version. Defaults to true"
  type        = bool
  default     = true
}
variable "networksecuritymanager_rule_name" {
  description = "(Required, Forces new resource) Name of the rule"
  type        = string
}
variable "networksecuritymanager_rule_tags" {
  description = "(Optional) Map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
variable "networksecuritymanager_rule_type" {
  description = "(Required) Type of the rule. CONFIGURATION rules contain firewall settings and INSPECTION rules contain rule groups. Valid values: CONFIGURATION, INSPECTION"
  type        = string
}
