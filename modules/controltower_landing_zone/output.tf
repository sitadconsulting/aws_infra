output "controltower_landing_zone_arn" {
  description = "The ARN of the landing zone"
  value       = element(concat(aws_controltower_landing_zone.controltower_landing_zone.*.arn, [""]), 0)
}
output "controltower_landing_zone_drift_status" {
  description = "The drift status summary of the landing zone"
  value       = element(concat(aws_controltower_landing_zone.controltower_landing_zone.*.drift_status, [""]), 0)
}
output "controltower_landing_zone_id" {
  description = "The identifier of the landing zone"
  value       = element(concat(aws_controltower_landing_zone.controltower_landing_zone.*.id, [""]), 0)
}
output "controltower_landing_zone_latest_available_version" {
  description = "The latest available version of the landing zone"
  value       = element(concat(aws_controltower_landing_zone.controltower_landing_zone.*.latest_available_version, [""]), 0)
}
