output "networkmanager_global_network_arn" {
  description = "Global Network ARN"
  value       = element(concat(aws_networkmanager_global_network.networkmanager_global_network.*.arn, [""]), 0)
}
