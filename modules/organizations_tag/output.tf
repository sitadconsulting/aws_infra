output "organizations_tag_id" {
  description = "Organizations resource identifier and key, separated by a comma (,)"
  value       = element(concat(aws_organizations_tag.organizations_tag.*.id, [""]), 0)
}
