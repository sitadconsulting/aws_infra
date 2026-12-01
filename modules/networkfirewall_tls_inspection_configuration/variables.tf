variable "networkfirewall_tls_inspection_configuration_description" {
  description = "(Optional) Description of the TLS inspection configuration"
  type        = string
  default     = null
}
variable "networkfirewall_tls_inspection_configuration_name" {
  description = "(Required, Forces new resource) Descriptive name of the TLS inspection configuration"
  type        = string
}
variable "networkfirewall_tls_inspection_configuration_encryption_configuration" {
  description = "(Optional) Encryption configuration block"
  type        = list(object({
    key_id = optional(string)
    type   = string
  }))
  default     = []
}
variable "networkfirewall_tls_inspection_configuration_tls_inspection_configuration" {
  description = "Required) TLS inspection configuration block"
  type        = list(object({
    server_certificate_configuration = list(object({
      certificate_authority_arn           = optional(string)
      check_certificate_revocation_status = optional(list(object({
        revoked_status_action = optional(string)
        unknown_status_action = optional(string)
      })), []) 
      scope                               = optional(list(object({
        protocols         = list(number)
        destination       = list(object({
          address_definition = string
        }))
        destination_ports = optional(list(object({
          from_ports = number
          to_ports   = number
        })), [])
        source            = optional(list(object({
          address_definition = string
        })), [])
        source_ports      = optional(list(object({
          from_ports = number
          to_ports   = number
        })), [])
      })), [])
      server_certificate                  = optional(list(object({
        resource_arn = optional(string)
      })), [])
    }))
  }))
}
