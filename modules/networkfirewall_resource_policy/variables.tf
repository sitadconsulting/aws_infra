variable "networkfirewall_resource_policy_policy" {
  description = "(Required) JSON formatted policy document that controls access to the Network Firewall resource. The policy must be provided without whitespaces"
  type        = string
}
variable "networkfirewall_resource_policy_resource_arn" {
  description = "(Required, Forces new resource) ARN of the rule group or firewall policy"
  type        = string
}
