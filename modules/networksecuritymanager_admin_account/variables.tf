variable "networksecuritymanager_admin_account_account_id" {
  description = "(Required, Forces new resource) AWS account ID to set as a Network Security Manager administrator account"
  type        = string
}
variable "networksecuritymanager_admin_account_priority" {
  description = "(Required) Priority of the administrator account, between 1 and 10"
  type        = number
}
variable "networksecuritymanager_admin_account_admin_scope" {
  description = "(Optional) Scope of what the administrator account can manage. If omitted, AWS applies its default scope"
  type        = list(object({
    firewall_type_scope = optional(list(object({
      all_firewall_types_enabled = optional(bool)
      firewall_types             = optional(string)
    })), [])
    scope_filter        = optional(list(object({
      include_all  = optional(bool)
      exclude_only = optional(list(object({
        accounts             = optional(list(string)) 
        organizational_units = optional(list(string))
      })), [])
      include_only = optional(list(object({
        accounts             = optional(list(string)) 
        organizational_units = optional(list(string))
      })), [])
    })), [])
  }))
  default     = []
}
