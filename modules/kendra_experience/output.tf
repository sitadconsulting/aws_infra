output "kendra_experience_arn" {
  description = "ARN of the Experience"
  value       = element(concat(aws_kendra_experience.kendra_experience.*.arn, [""]), 0)
}
output "kendra_experience_endpoints" {
  description = "Shows the endpoint URLs for your Amazon Kendra experiences. The URLs are unique and fully hosted by AWS"
  value       = element(concat(aws_kendra_experience.kendra_experience.*.endpoints, [""]), 0)
}
output "kendra_experience_experience_id" {
  description = "Unique identifier of the experience"
  value       = element(concat(aws_kendra_experience.kendra_experience.*.experience_id, [""]), 0)
}
output "kendra_experience_id" {
  description = "Unique identifiers of the experience and index separated by a slash (/)"
  value       = element(concat(aws_kendra_experience.kendra_experience.*.id, [""]), 0)
}
output "kendra_experience_status" {
  description = "Current processing status of your Amazon Kendra experience"
  value       = element(concat(aws_kendra_experience.kendra_experience.*.status, [""]), 0)
}
