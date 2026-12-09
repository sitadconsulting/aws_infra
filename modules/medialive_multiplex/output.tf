output "medialive_multiplex_arn" {
  description = "ARN of the Multiplex"
  value       = element(concat(aws_medialive_multiplex.medialive_multiplex.*.arn, [""]), 0)
}
