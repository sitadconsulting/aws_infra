variable "networkfirewall_logging_configuration_firewall_arn" {
  description = "(Required, Forces new resource) ARN of the Network Firewall firewall"
  type        = string
}
variable "networkfirewall_logging_configuration_enable_monitoring_dashboard" {
  description = "(Optional) Whether to enable the detailed firewall monitoring dashboard on the firewall. Defaults to false"
  type        = bool
  default     = null
}
variable "networkfirewall_logging_configuration_logging_configuration" {
  description = "(Required) A configuration block describing how AWS Network Firewall performs logging for a firewall"
  type        = list(object({
    log_destination_config = list(object({
      log_destination      = map(string)
      log_destination_type = string
      log_type             = string
    }))
  }))
}
