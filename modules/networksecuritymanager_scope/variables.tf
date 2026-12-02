variable "networksecuritymanager_scope_description" {
  description = "(Optional) Description of the scope"
  type        = string
  default     = null
}
variable "networksecuritymanager_scope_is_published" {
  description = "(Optional) Whether to publish the scope. When true, the scope is saved in the published (ACTIVE) state. When false, it is saved as a draft (DRAFT); for a published scope, the draft is saved on top of the published version. Defaults to true"
  type        = bool
  default     = true
}
variable "networksecuritymanager_scope_name" {
  description = "(Required, Forces new resource) Name of the scope"
  type        = string
}
variable "networksecuritymanager_scope_specialized_scope_type" {
  description = "(Optional, Forces new resource) Specialized type of the scope. Omit to create a standard scope that can be associated with a deployment. A specialized scope can only be used for the purpose its type defines and can't be associated with a deployment. Valid values: IGW_FIREWALL_SUBNET_CONNECTIVITY_OVERRIDE, for a scope that selects the subnets of an Internet Gateway Firewall policy's subnet_connectivity_override"
  type        = string
  default     = null
}
variable "networksecuritymanager_scope_tags" {
  description = "(Optional) Map of tags to assign to the resource"
  type        = map(string)
  default     = {}
}
variable "networksecuritymanager_scope_scope_configuration" {
  description = "(Required) Accounts and resources that are in scope"
  type        = list(object({
    account_filter = optional(list(object({
      include_all = optional(bool)
      exclude     = optional(list(object({
        account_ids          = optional(list(string))
        organizational_units = optional(list(string))
      })), [])
      include     = optional(list(object({
        account_ids          = optional(list(string))
        organizational_units = optional(list(string))
      })), [])
    })), [])
    resource_scope = list(object({
      include_all   = optional(bool)
      resource_type = string
      exclude       = optional(list(object({
        explicit_arns = optional(list(string))
        expression    = optional(list(object({
          and      = optional(list(object({
            tags       = optional(map(string))
            alb_config = optional(list(object({
              ip_address_type = optional(string)
              scheme          = optional(string)
            })), [])
          })), [])
          criteria = optional(list(object({
            tags       = optional(map(string))
            alb_config = optional(list(object({
              ip_address_type = optional(string)
              scheme          = optional(string)
            })), [])
          })), [])
          not      = optional(list(object({
            tags       = optional(map(string))
            alb_config = optional(list(object({
              ip_address_type = optional(string)
              scheme          = optional(string)
            })), [])
          })), [])
          or       = optional(list(object({
            tags       = optional(map(string))
            alb_config = optional(list(object({
              ip_address_type = optional(string)
              scheme          = optional(string)
            })), [])
          })), [])
        })), [])
      })), [])
      include       = optional(list(object({
        explicit_arns = optional(list(string))
        expression    = optional(list(object({
          and      = optional(list(object({
            tags       = optional(map(string))
            alb_config = optional(list(object({
              ip_address_type = optional(string)
              scheme          = optional(string)
            })), [])
          })), [])
          criteria = optional(list(object({
            tags       = optional(map(string))
            alb_config = optional(list(object({
              ip_address_type = optional(string)
              scheme          = optional(string)
            })), [])
          })), [])
          not      = optional(list(object({
            tags       = optional(map(string))
            alb_config = optional(list(object({
              ip_address_type = optional(string)
              scheme          = optional(string)
            })), [])
          })), [])
          or       = optional(list(object({
            tags       = optional(map(string))
            alb_config = optional(list(object({
              ip_address_type = optional(string)
              scheme          = optional(string)
            })), [])
          })), [])
        })), [])
      })), [])

    }))
  }))
}
