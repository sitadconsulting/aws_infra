output "medialive_input_security_group_arn" {
  description = "ARN of the InputSecurityGroup"
  value       = element(concat(aws_medialive_input_security_group.medialive_input_security_group.*.arn, [""]), 0)
}
output "medialive_input_security_group_id" {
  description = "InputSecurityGroup ID"
  value       = element(concat(aws_medialive_input_security_group.medialive_input_security_group.*.id, [""]), 0)
}
output "medialive_input_security_group_inputs" {
  description = "List of inputs currently using this InputSecurityGroup"
  value       = element(concat(aws_medialive_input_security_group.medialive_input_security_group.*.inputs, [""]), 0)
}
