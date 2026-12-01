variable "networkfirewall_rule_group_capacity" {
  description = "(Required, Forces new resource) The maximum number of operating resources that this rule group can use. For a stateless rule group, the capacity required is the sum of the capacity requirements of the individual rules. For a stateful rule group, the minimum capacity required is the number of individual rules"
  type        = number 
}
variable "networkfirewall_rule_group_description" {
  description = "(Optional) A friendly description of the rule group"
  type        = string
  default     = null
}
variable "networkfirewall_rule_group_name" {
  description = "(Required, Forces new resource) A friendly name of the rule group"
  type        = string
}
variable "networkfirewall_rule_group_rules" {
  description = "(Optional) The stateful rule group rules specifications in Suricata file format, with one rule per line. Use this to import your existing Suricata compatible rule groups. Required unless rule_group is specified"
  type        = string
  default     = null
}
variable "networkfirewall_rule_group_tags" {
  description = "(Optional) A map of key:value pairs to associate with the resource"
  type        = map(string)
  default     = {}
}
variable "networkfirewall_rule_group_type" {
  description = "(Required) Whether the rule group is stateless (containing stateless rules) or stateful (containing stateful rules). Valid values include: STATEFUL or STATELESS"
  type        = string
}
variable "networkfirewall_rule_group_encryption_configuration" {
  description = "(Optional) KMS encryption configuration settings"
  type        = list(object({
    key_id = optional(string)
    type   = string
  }))
  default     = []
}
variable "networkfirewall_rule_group_rule_group" {
  description = "(Optional) A configuration block that defines the rule group rules. Required unless rules is specified"
  type        = list(object({
    reference_sets = optional(list(object({
      ip_set_references = optional(list(object({
        key           = string
        reference_arn = string
      })), [])
    })), [])
    rule_variables        = optional(list(object({
      ip_sets   = optonal(list(object({
        key    = string
        ip_set = list(object({
          definition = list(string)
        }))
      })), [])
      port_sets = optional(list(object({
        key      = string
        port_set = list(object({
          definition = list(string)
        }))
      })), [])
    })), [])
    rules_source          = list(object({
      rules_source_list                  = optional(list(object({
        generated_rules_type = string
        target_types         = list(string)
        targets              = list(string)
      })), [])
      stateful_rule                      = optional(list(object({
        action = string
        header = list(object({
          destination      = string
          destination_port = string
          direction        = string
          protocol         = string
          source           = string
          source_port      = string
        }))
        rule_option = list(object({
          keyword  = string
          settings = optional(list(string))
        }))
      })), [])
      stateless_rules_and_custom_actions = optional(list(object({
        custom_action  = optional(list(object({
          action_name       = string
          action_definition = list(object({
            publish_metric_action = list(object({
              dimension = list(object({
                value = string
              }))
            }))
          }))
        })), [])
        stateless_rule = list(object({
          priority        = number
          rule_definition = list(object({
            actions          = list(string)
            match_attributes = list(object({
              protocols        = optional(list(number))
              destination      = optional(list(object({
                address_definition = string
              })), [])
              destination_port = optional(list(object({
                from_port = number
                to_port   = optional(number)
              })), [])
              source           = optional(list(object({
                address_definition = string
              })), [])
              source_port      = optional(list(object({
                from_port = number
                to_port   = optional(number)
              })), [])
              tcp_flag         = optional(list(object({
                flags = list(string)
                masks = optional(list(string))
              })), []) 
            }))
          }))
        }))
      })), []) 
    }))
    stateful_rule_options = optional(list(object({
      rule_order = string
    })), [])
  }))
  default     = []
}
