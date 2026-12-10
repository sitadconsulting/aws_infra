output "kendra_faq_arn" {
  description = "ARN of the FAQ"
  value       = element(concat(aws_kendra_faq.kendra_faq.*.arn, [""]), 0)
}
output "kendra_faq_created_at" {
  description = "Unix datetime that the FAQ was created"
  value       = element(concat(aws_kendra_faq.kendra_faq.*.created_at, [""]), 0)
}
output "kendra_faq_error_message" {
  description = "When the Status field value is FAILED, this contains a message that explains why"
  value       = element(concat(aws_kendra_faq.kendra_faq.*.error_message, [""]), 0)
}
output "kendra_faq_faq_id" {
  description = "Identifier of the FAQ"
  value       = element(concat(aws_kendra_faq.kendra_faq.*.faq_id, [""]), 0)
}
output "kendra_faq_id" {
  description = "Unique identifiers of the FAQ and index separated by a slash (/)"
  value       = element(concat(aws_kendra_faq.kendra_faq.*.id, [""]), 0)
}
output "kendra_faq_status" {
  description = "Status of the FAQ. It is ready to use when the status is ACTIVE"
  value       = element(concat(aws_kendra_faq.kendra_faq.*.status, [""]), 0)
}
output "kendra_faq_updated_at" {
  description = "Date and time that the FAQ was last updated"
  value       = element(concat(aws_kendra_faq.kendra_faq.*.updated_at, [""]), 0)
}
