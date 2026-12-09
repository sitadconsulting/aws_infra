output "cur_report_definition_arn" {
  description = "ARN specifying the cur report"
  value       = element(concat(aws_cur_report_definition.cur_report_definition.*.arn, [""]), 0)
}
