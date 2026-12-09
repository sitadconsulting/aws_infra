output "controltower_baseline_arn" {
  description = "ARN of the Baseline"
  value       = element(concat(aws_controltower_baseline.controltower_baseline.*.arn, [""]), 0)
}
output "controltower_baseline_operaton_identifier" {
  description = "The ID (in UUID format) of the asynchronous operation"
  value       = element(concat(aws_controltower_baseline.controltower_baseline.*.operaton_identifier, [""]), 0)
}
