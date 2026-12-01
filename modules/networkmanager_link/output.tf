output "networkmanager_link_arn" {
  description = "Link ARN"
  value       = element(concat(aws_networkmanager_link.networkmanager_link.*.arn, [""]), 0)
}
