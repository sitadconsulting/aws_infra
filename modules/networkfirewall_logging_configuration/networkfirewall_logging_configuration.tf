resource "aws_networkfirewall_logging_configuration" "networkfirewall_logging_configuration" {
  firewall_arn                = var.networkfirewall_logging_configuration_firewall_arn
  enable_monitoring_dashboard = var.networkfirewall_logging_configuration_enable_monitoring_dashboard

  dynamic "logging_configuration" {
    for_each = var.networkfirewall_logging_configuration_logging_configuration
      content {
        dynamic "log_destination_config" {
          for_each = logging_configuration.value.log_destination_config
            content {
              log_destination      = log_destination_config.value["log_destination"]
              log_destination_type = log_destination_config.value["log_destination_type"]
              log_type             = log_destination_config.value["log_type"]
            }
        }
      }
  }
}
