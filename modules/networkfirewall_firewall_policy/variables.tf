variable "networkfirewall_firewall_policy_description" {
  description = "(Optional) A friendly description of the firewall policy"
  type        = string
  default     = null
}
variable "networkfirewall_firewall_policy_name" {
  description = "(Required, Forces new resource) A friendly name of the firewall policy"
  type        = string
}
variable "networkfirewall_firewall_policy_tags" {
  description = "(Optional) Map of resource tags to associate with the resource"
  type        = map(string)
  default     = {}
}
variable "networkfirewall_firewall_policy_encryption_configuration" {
  description = "(Optional) KMS encryption configuration settings"
  type        = list(object({
    key_id = optional(string)
    type   = string
  }))
  default     = []
}
variable "networkfirewall_firewall_policy_firewall_policy" {
  description = "(Required) A configuration block describing the rule groups and policy actions to use in the firewall policy"
  type        = list(object({
    enable_tls_session_holding         = optional(bool)
    stateful_default_actions           = optional(list(string))
    stateless_default_actions          = list(string)
    stateless_fragment_default_actions = list(string)
    tls_inspection_configuration_arn   = optional(string)
    policy_variables                   = optional(list(object({
      rule_variables = optional(list(object({
        key    = string
        ip_set = list(object({
          definition = list(string)
        }))
      })), [])
    })), [])
    route53_resolved_ip_validation     = optional(list(object({
      action                                  = string
      dns_expiry_exception_policy             = string
      dns_firewall_rule_group_id              = string
      bypass_destination_validation_ip_ranges = optional(list(string))
      source_ip_ranges                        = optional(list(string))
    })), [])
    stateful_engine_options            = optional(list(object({
      rule_order              = optional(string)
      stream_exception_policy = optional(string)
      flow_timeouts           = optional(list(object({
        tcp_idle_timeout_seconds = optional(number)
      })), [])
    })), [])
    stateful_rule_group_reference      = optional(list(object({
      deep_threat_inspection = optional(bool)
      priority               = optional(number)
      resource_arn           = string
      override               = optional(list(object({
        action = optional(string)
      })), [])
    })), [])
    stateless_custom_action            = optional(list(object({
      action_name       = string 
      action_definition = list(object({
        publish_metric_action = list(object({
          dimension = list(object({
            value = string
          }))
        }))
      }))
    })), [])
    stateless_rule_group_reference     = optional(list(object({
      priority     = number
      resource_arn = string
    })), [])
  }))
}
