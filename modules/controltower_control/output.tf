output "controltower_control_arn" {
  description = "The ARN of the EnabledControl resource"
  value       = element(concat(aws_controltower_control.controltower_control.*.arn, [""]), 0)
}
output "controltower_control_id" {
  description = "The ARN of the organizational unit"
  value       = element(concat(aws_controltower_control.controltower_control.*.id, [""]), 0)
}
