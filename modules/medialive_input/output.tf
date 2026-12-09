output "medialive_input_arn" {
  description = "ARN of the Input"
  value       = element(concat(aws_medialive_input.medialive_input.*.arn, [""]), 0)
}
output "medialive_input_attached_channels" {
  description = "Channels attached to Input"
  value       = element(concat(aws_medialive_input.medialive_input.*.attached_channels, [""]), 0)
}
output "medialive_input_input_class" {
  description = "Input class"
  value       = element(concat(aws_medialive_input.medialive_input.*.input_class, [""]), 0)
}
output "medialive_input_input_partner_ids" {
  description = "IDs for all Inputs which are partners of this one"
  value       = element(concat(aws_medialive_input.medialive_input.*.input_partner_ids, [""]), 0)
}
output "medialive_input_input_source_type" {
  description = "Source type of the input"
  value       = element(concat(aws_medialive_input.medialive_input.*.input_source_type, [""]), 0)
}
