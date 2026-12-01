output "networkfirewall_tls_inspection_configuration_arn" {
  description = "ARN of the TLS Inspection Configuration"
  value       = element(concat(aws_networkfirewall_tls_inspection_configuration.networkfirewall_tls_inspection_configuration.*.arn, [""]), 0)
}
output "networkfirewall_tls_inspection_configuration_certificate_authority" {
  description = "Certificate Manager certificate block"
  value       = element(concat(aws_networkfirewall_tls_inspection_configuration.networkfirewall_tls_inspection_configuration.*.certificate_authority, [""]), 0)
}
output "networkfirewall_tls_inspection_configuration_certificates" {
  description = "List of certificate blocks describing certificates associated with the TLS inspection configuration"
  value       = element(concat(aws_networkfirewall_tls_inspection_configuration.networkfirewall_tls_inspection_configuration.*.certificates, [""]), 0)
}
output "networkfirewall_tls_inspection_configuration_number_of_associations" {
  description = "Number of firewall policies that use this TLS inspection configuration"
  value       = element(concat(aws_networkfirewall_tls_inspection_configuration.networkfirewall_tls_inspection_configuration.*.number_of_associations, [""]), 0)
}
output "networkfirewall_tls_inspection_configuration_tls_inspection_configuration_id" {
  description = "A unique identifier for the TLS inspection configuration"
  value       = element(concat(aws_networkfirewall_tls_inspection_configuration.networkfirewall_tls_inspection_configuration.*.tls_inspection_configuration_id, [""]), 0)
}
output "networkfirewall_tls_inspection_configuration_update_token" {
  description = "String token used when updating the rule group"
  value       = element(concat(aws_networkfirewall_tls_inspection_configuration.networkfirewall_tls_inspection_configuration.*.update_token, [""]), 0)
}
