output "kendra_thesaurus_arn" {
  description = "ARN of the thesaurus"
  value       = element(concat(aws_kendra_thesaurus.kendra_thesaurus.*.arn, [""]), 0)
}
output "kendra_thesaurus_id" {
  description = "Unique identifiers of the thesaurus and index separated by a slash (/)"
  value       = element(concat(aws_kendra_thesaurus.kendra_thesaurus.*.id, [""]), 0)
}
output "kendra_thesaurus_status" {
  description = "Current status of the thesaurus"
  value       = element(concat(aws_kendra_thesaurus.kendra_thesaurus.*.status, [""]), 0)
}
output "kendra_thesaurus_thesaurus_id" {
  description = "Unique identifier of the thesaurus"
  value       = element(concat(aws_kendra_thesaurus.kendra_thesaurus.*.thesaurus_id, [""]), 0)
}
