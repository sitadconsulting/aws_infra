output "networkmanager_site_arn" {
  description = "Site ARN"
  value       = element(concat(aws_networkmanager_site.networkmanager_site.*.arn, [""]), 0)
}
