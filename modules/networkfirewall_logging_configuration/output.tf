output "networkfirewall_logging_configuration_id" {
  description = "ARN of the associated firewall"
  value       = element(concat(aws_networkfirewall_logging_configuration.networkfirewall_logging_configuration.*.id, [""]), 0)
}
