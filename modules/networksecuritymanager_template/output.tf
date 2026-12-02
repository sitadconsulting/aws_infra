output "networksecuritymanager_template_arn" {
  description = "ARN of the template"
  value       = element(concat(aws_networksecuritymanager_template.networksecuritymanager_template.*.arn, [""]), 0)
}
