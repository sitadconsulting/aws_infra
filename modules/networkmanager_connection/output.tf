output "networkmanager_connection_arn" {
  description = "ARN of the connection"
  value       = element(concat(aws_networkmanager_connection.networkmanager_connection.*.arn, [""]), 0)
}
